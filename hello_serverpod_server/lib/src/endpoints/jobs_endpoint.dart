import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Serves cached SerpApi internships and tracks user applications.
class JobsEndpoint extends Endpoint {
  static const Duration _cacheTtl = Duration(hours: 24);

  /// Returns cached internships, refreshing from SerpApi if empty or >24h old.
  Future<List<Job>> getJobs(
    Session session, {
    String? query,
    String? workMode,
  }) async {
    var jobs = await Job.db.find(
      session,
      orderBy: (t) => t.fetchedAt.desc(),
      limit: 50,
    );

    final purged = await _purgeNonIndiaJobs(session, jobs);
    if (purged) {
      jobs = await Job.db.find(
        session,
        orderBy: (t) => t.fetchedAt.desc(),
        limit: 50,
      );
    }

    final backfilled = await _backfillMissingApplyUrls(session, jobs);
    if (backfilled) {
      jobs = await Job.db.find(
        session,
        orderBy: (t) => t.fetchedAt.desc(),
        limit: 50,
      );
    }

    final isStale = jobs.isEmpty ||
        DateTime.now().toUtc().difference(jobs.first.fetchedAt) > _cacheTtl;

    if (isStale) {
      await _refreshJobsCache(session, query: query);
      jobs = await Job.db.find(
        session,
        orderBy: (t) => t.fetchedAt.desc(),
        limit: 50,
      );
    }

    final q = query?.trim().toLowerCase() ?? '';
    final mode = workMode?.trim().toLowerCase() ?? '';

    return jobs.where((job) {
      if (mode.isNotEmpty &&
          mode != 'all' &&
          job.workMode.toLowerCase() != mode) {
        return false;
      }
      if (q.isEmpty) return true;
      return job.role.toLowerCase().contains(q) ||
          job.company.toLowerCase().contains(q) ||
          job.location.toLowerCase().contains(q);
    }).toList();
  }

  /// Returns top matched jobs for the logged-in user based on skills/roles.
  Future<List<Job>> getTopMatches(Session session) async {
    final jobs = await getJobs(session);
    final authInfo = session.authenticated;
    if (authInfo == null) return jobs.take(5).toList();

    final userId = authInfo.userIdentifier.hashCode;
    final profile = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(userId),
    );
    if (profile == null) return jobs.take(5).toList();

    final userSkills = profile.skills.map((s) => s.toLowerCase()).toSet();
    final userRoles = profile.targetRoles.map((r) => r.toLowerCase()).toSet();

    final scored = jobs.map((job) {
      var score = 0;
      for (final req in job.requiredSkills) {
        if (userSkills.contains(req.toLowerCase())) score += 20;
      }
      for (final role in userRoles) {
        if (job.role.toLowerCase().contains(role)) score += 15;
      }
      return (job: job, score: score);
    }).toList()
      ..sort((a, b) => b.score.compareTo(a.score));

    return scored.take(5).map((e) => e.job).toList();
  }

  /// Upserts an [Application] row for (userInfoId, jobId).
  Future<Application> saveApplication(
    Session session,
    int jobId,
    String status,
  ) async {
    final userId = _requireUserId(session);
    final existing = await Application.db.findFirstRow(
      session,
      where: (t) => t.userInfoId.equals(userId) & t.jobId.equals(jobId),
    );

    final row = Application(
      id: existing?.id,
      userInfoId: userId,
      jobId: jobId,
      status: status,
      updatedAt: DateTime.now().toUtc(),
    );

    return existing == null
        ? Application.db.insertRow(session, row)
        : Application.db.updateRow(session, row);
  }

  /// Returns all [Application] rows for the logged-in user.
  Future<List<Application>> getApplications(Session session) async {
    final userId = _requireUserId(session);
    return Application.db.find(
      session,
      where: (t) => t.userInfoId.equals(userId),
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  int _requireUserId(Session session) {
    final authInfo = session.authenticated;
    if (authInfo == null) {
      throw Exception('Authentication required.');
    }
    return authInfo.userIdentifier.hashCode;
  }

  Future<void> _refreshJobsCache(Session session, {String? query}) async {
    final apiKey = session.serverpod.getPassword('serpapiApiKey') ??
        Platform.environment['SERPAPI_API_KEY'];

    List<Job> fetched = [];
    if (apiKey != null && apiKey.isNotEmpty) {
      try {
        fetched = await _fetchFromSerpApi(
          apiKey,
          query: (query == null || query.trim().isEmpty)
              ? 'software developer intern India'
              : '${query.trim()} India',
        );
      } catch (e) {
        session.log('SerpApi fetch failed, using seed fallback: $e');
      }
    }

    if (fetched.isEmpty) {
      fetched = _seedJobs();
    }

    for (final job in fetched) {
      final existing = await Job.db.findFirstRow(
        session,
        where: (t) => t.externalId.equals(job.externalId),
      );
      if (existing == null) {
        await Job.db.insertRow(session, job);
      } else {
        await Job.db.updateRow(session, job.copyWith(id: existing.id));
      }
    }
  }

  Future<List<Job>> _fetchFromSerpApi(
    String apiKey, {
    required String query,
  }) async {
    final uri = Uri.https('serpapi.com', '/search.json', {
      'engine': 'google_jobs',
      'q': query,
      'location': 'India',
      'gl': 'in',
      'api_key': apiKey,
    });

    final httpClient = HttpClient();
    try {
      final request = await httpClient.getUrl(uri);
      final response = await request.close();
      if (response.statusCode != 200) return [];

      final body = await response.transform(utf8.decoder).join();
      final json = jsonDecode(body) as Map<String, dynamic>;
      final results = (json['jobs_results'] as List<dynamic>?) ?? [];
      final now = DateTime.now().toUtc();

      return results.take(15).map((raw) {
        final item = raw as Map<String, dynamic>;
        final title = (item['title'] as String?) ?? 'Software Intern';
        final company = (item['company_name'] as String?) ?? 'Tech Startup';
        final location = (item['location'] as String?) ?? 'Remote';
        final desc = (item['description'] as String?) ?? '';
        final extId = (item['job_id'] as String?) ??
            '${company.toLowerCase()}_${title.toLowerCase()}'.hashCode.toString();
        final extensions =
            (item['detected_extensions'] as Map<String, dynamic>?) ?? {};
        final posted = (extensions['posted_at'] as String?) ?? 'Recently';
        final workFromHome = extensions['work_from_home'] == true;

        final applyOptions = item['apply_options'] as List<dynamic>?;
        final relatedLinks = item['related_links'] as List<dynamic>?;
        final applyUrl = (applyOptions != null && applyOptions.isNotEmpty
                ? (applyOptions.first as Map<String, dynamic>)['link']
                    as String?
                : null) ??
            (item['share_link'] as String?) ??
            (relatedLinks != null && relatedLinks.isNotEmpty
                ? (relatedLinks.first as Map<String, dynamic>)['link']
                    as String?
                : null);

        return Job(
          externalId: extId,
          role: title,
          company: company,
          location: location,
          workMode: workFromHome ? 'Remote' : 'Hybrid',
          stipend: (extensions['salary'] as String?) ?? 'Competitive',
          duration: '12 weeks',
          description: desc.length > 600 ? '${desc.substring(0, 600)}...' : desc,
          requiredSkills: _extractSkills('$title $desc'),
          postedAgo: posted,
          applyUrl: applyUrl,
          fetchedAt: now,
        );
      }).toList();
    } finally {
      httpClient.close();
    }
  }

  List<String> _extractSkills(String text) {
    const known = [
      'Flutter',
      'Dart',
      'React',
      'Python',
      'ML',
      'SQL',
      'Node',
      'Figma',
      'TypeScript',
      'Cybersecurity',
    ];
    final lower = text.toLowerCase();
    final matched =
        known.where((s) => lower.contains(s.toLowerCase())).toList();
    return matched.isEmpty ? ['Flutter', 'Git', 'REST APIs'] : matched;
  }

  Future<bool> _purgeNonIndiaJobs(Session session, List<Job> jobs) async {
    const blocked = [
      'pa',
      'philadelphia',
      'king of prussia',
      'kennett square',
      'bala cynwyd',
      'pottstown',
      'bristol',
      'san francisco',
      'new york',
      'london',
    ];
    var removedAny = false;
    for (final job in jobs) {
      final loc = job.location.toLowerCase();
      if (blocked.any((b) => loc.contains(b))) {
        await Job.db.deleteRow(session, job);
        removedAny = true;
      }
    }
    return removedAny;
  }

  Future<bool> _backfillMissingApplyUrls(
    Session session,
    List<Job> jobs,
  ) async {
    const companyUrls = {
      'razorpay': 'https://razorpay.com/jobs/',
      'zerodha': 'https://zerodha.com/careers/',
      'cred': 'https://careers.cred.club/',
      'postman': 'https://www.postman.com/company/careers/',
      'swiggy': 'https://careers.swiggy.com/',
      'zomato': 'https://www.zomato.com/careers',
      'phonepe': 'https://www.phonepe.com/careers/',
      'flipkart': 'https://www.flipkartcareers.com/',
      'freshworks': 'https://www.freshworks.com/company/careers/',
      'zepto': 'https://www.zeptonow.com/careers',
      'meesho': 'https://www.meesho.io/jobs',
      'groww': 'https://groww.in/careers',
    };

    var updatedAny = false;
    for (final job in jobs) {
      if (job.applyUrl != null && job.applyUrl!.trim().isNotEmpty) continue;

      final comp = job.company.toLowerCase();
      final title = job.role.toLowerCase();
      String? url;

      if (comp.contains('thales') && title.contains('cyber')) {
        url =
            'https://careers.thalesgroup.com/fr/fr/job/R0328167/Cyber-Security-Software-Development';
      } else if (comp.contains('thales')) {
        url =
            'https://careers.thalesgroup.com/global/en/job/R0347867/Software-Intern';
      } else if (comp.contains('palo alto')) {
        url = 'https://paloaltonetworks.wd5.myworkdayjobs.com/panwexternalcareers';
      } else if (comp.contains('cisco')) {
        url =
            'https://careers.cisco.com/global/en/job/CISCISGLOBAL2030165EXTERNALENGLOBAL/Leader-Solutions-Engineer-Security-Bangalore-India-%C2%A0';
      } else {
        for (final entry in companyUrls.entries) {
          if (comp.contains(entry.key)) {
            url = entry.value;
            break;
          }
        }
      }

      if (url != null) {
        await Job.db.updateRow(session, job.copyWith(applyUrl: url));
        updatedAny = true;
      }
    }
    return updatedAny;
  }

  List<Job> _seedJobs() {
    final now = DateTime.now().toUtc();
    return [
      Job(
        externalId: 'seed_razorpay_flutter',
        role: 'Flutter Developer Intern',
        company: 'Razorpay',
        location: 'Bengaluru',
        workMode: 'Hybrid',
        stipend: '₹35,000/mo',
        duration: '12 weeks',
        description:
            'Build fast, reliable mobile checkout and merchant dashboard experiences in Flutter.\n\n• Own state management and offline caching for merchant flows.\n• Collaborate with product designers on crisp dark-mode UI.',
        requiredSkills: ['Flutter', 'Dart', 'REST APIs'],
        postedAgo: '2h ago',
        applyUrl: 'https://razorpay.com/jobs/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_zerodha_frontend',
        role: 'Frontend Engineer Intern',
        company: 'Zerodha',
        location: 'Bengaluru',
        workMode: 'On-site',
        stipend: '₹30,000/mo',
        duration: '16 weeks',
        description:
            'Craft clean, low-latency web interfaces for retail investing and analytics tools.\n\n• Optimize chart rendering and keyboard-first workflows.\n• Ship accessible UI components.',
        requiredSkills: ['React', 'TypeScript', 'UI Systems'],
        postedAgo: '6h ago',
        applyUrl: 'https://zerodha.com/careers/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_cred_design',
        role: 'Product Design Intern',
        company: 'CRED',
        location: 'Remote (India)',
        workMode: 'Remote',
        stipend: '₹25,000/mo',
        duration: '12 weeks',
        description:
            'Design high-craft mobile flows, micro-interactions, and design system components.\n\n• Partner with engineers from Figma prototype to shipped build.',
        requiredSkills: ['Figma', 'Design Systems', 'Prototyping'],
        postedAgo: '1d ago',
        applyUrl: 'https://careers.cred.club/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_postman_backend',
        role: 'Backend Engineering Intern',
        company: 'Postman',
        location: 'Hyderabad',
        workMode: 'Hybrid',
        stipend: '₹40,000/mo',
        duration: '12 weeks',
        description:
            'Work on distributed API testing, caching, and developer tooling services.\n\n• Build scalable REST endpoints and Postgres queries.',
        requiredSkills: ['Node', 'SQL', 'Python'],
        postedAgo: '2d ago',
        applyUrl: 'https://www.postman.com/company/careers/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_swiggy_ml',
        role: 'ML & Data Science Intern',
        company: 'Swiggy',
        location: 'Bengaluru',
        workMode: 'Hybrid',
        stipend: '₹35,000/mo',
        duration: '16 weeks',
        description:
            'Improve ETA prediction and restaurant ranking models using real-time order signals.\n\n• Run offline evaluations and feature pipelines in Python.',
        requiredSkills: ['Python', 'ML', 'SQL'],
        postedAgo: '4d ago',
        applyUrl: 'https://careers.swiggy.com/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_zomato_android',
        role: 'Mobile App Intern (Flutter)',
        company: 'Zomato',
        location: 'Delhi NCR',
        workMode: 'On-site',
        stipend: '₹28,000/mo',
        duration: '12 weeks',
        description:
            'Ship smooth consumer ordering and live delivery tracking screens.\n\n• Profile frame times and reduce app startup latency.',
        requiredSkills: ['Flutter', 'Dart', 'Git'],
        postedAgo: '6d ago',
        applyUrl: 'https://www.zomato.com/careers',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_phonepe_security',
        role: 'Cybersecurity Intern',
        company: 'PhonePe',
        location: 'Pune',
        workMode: 'Hybrid',
        stipend: '₹25,000/mo',
        duration: '12 weeks',
        description:
            'Assist the application security team with threat modeling and automated vulnerability scans.\n\n• Review auth flows and API rate-limiting.',
        requiredSkills: ['Cybersecurity', 'Python', 'SQL'],
        postedAgo: '10d ago',
        applyUrl: 'https://www.phonepe.com/careers/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_flipkart_fullstack',
        role: 'Full Stack Intern',
        company: 'Flipkart',
        location: 'Bengaluru',
        workMode: 'Hybrid',
        stipend: '₹32,000/mo',
        duration: '16 weeks',
        description:
            'Build internal seller analytics dashboards and inventory sync tools.\n\n• Work across React, Node, and PostgreSQL.',
        requiredSkills: ['React', 'Node', 'SQL'],
        postedAgo: '14d ago',
        applyUrl: 'https://www.flipkartcareers.com/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_freshworks_qa',
        role: 'Software Engineering Intern',
        company: 'Freshworks',
        location: 'Chennai',
        workMode: 'Hybrid',
        stipend: '₹20,000/mo',
        duration: '12 weeks',
        description:
            'Contribute to CRM workflow automation and customer support widgets.\n\n• Write clean unit and integration tests.',
        requiredSkills: ['React', 'TypeScript', 'REST APIs'],
        postedAgo: '14d ago',
        applyUrl: 'https://www.freshworks.com/company/careers/',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_zepto_backend',
        role: 'Backend Intern',
        company: 'Zepto',
        location: 'Mumbai',
        workMode: 'On-site',
        stipend: '₹15,000/mo',
        duration: '12 weeks',
        description:
            'Optimize dark-store inventory allocation and order dispatch APIs.\n\n• Monitor Postgres query performance.',
        requiredSkills: ['Python', 'SQL', 'Git'],
        postedAgo: '21d ago',
        applyUrl: 'https://www.zeptonow.com/careers',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_meesho_opensource',
        role: 'Open Source Flutter Intern',
        company: 'Meesho',
        location: 'Remote (India)',
        workMode: 'Remote',
        stipend: 'Unpaid',
        duration: '8 weeks',
        description:
            'Contribute to open-source Flutter UI packages and accessibility tooling.\n\n• Great for first-time builders shipping public PRs.',
        requiredSkills: ['Flutter', 'Dart', 'Git'],
        postedAgo: '2d ago',
        applyUrl: 'https://www.meesho.io/jobs',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_groww_product',
        role: 'Product Engineering Intern',
        company: 'Groww',
        location: 'Bengaluru',
        workMode: 'Hybrid',
        stipend: 'Not specified',
        duration: '12 weeks',
        description:
            'Partner with product managers and engineers to prototype new mutual fund discovery flows.',
        requiredSkills: ['Flutter', 'React', 'Figma'],
        postedAgo: '6d ago',
        applyUrl: 'https://groww.in/careers',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_thales_cyber',
        role: 'Cyber Security Software Development',
        company: 'Thales',
        location: 'Bengaluru',
        workMode: 'Hybrid',
        stipend: '₹30,000/mo',
        duration: '12 weeks',
        description:
            'Develop and test security modules and cryptographic tooling for enterprise systems.\n\n• Work with security engineers on vulnerability analysis.',
        requiredSkills: ['Cybersecurity', 'Python', 'SQL'],
        postedAgo: '1d ago',
        applyUrl:
            'https://careers.thalesgroup.com/fr/fr/job/R0328167/Cyber-Security-Software-Development',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_palo_alto_security',
        role: 'Security Intern',
        company: 'Palo Alto Networks',
        location: 'Bengaluru',
        workMode: 'Hybrid',
        stipend: '₹35,000/mo',
        duration: '12 weeks',
        description:
            'Support cloud security posture automation and threat detection pipelines.\n\n• Analyze network telemetry and security alerts.',
        requiredSkills: ['Cybersecurity', 'Python', 'SQL'],
        postedAgo: '4d ago',
        applyUrl:
            'https://paloaltonetworks.wd5.myworkdayjobs.com/panwexternalcareers',
        fetchedAt: now,
      ),
      Job(
        externalId: 'seed_thales_software',
        role: 'Software Intern',
        company: 'Thales',
        location: 'Bengaluru',
        workMode: 'Hybrid',
        stipend: '₹28,000/mo',
        duration: '12 weeks',
        description:
            'Build internal engineering tools and automated test suites for aerospace & defense software.',
        requiredSkills: ['Python', 'Git', 'SQL'],
        postedAgo: '6d ago',
        applyUrl:
            'https://careers.thalesgroup.com/global/en/job/R0347867/Software-Intern',
        fetchedAt: now,
      ),
    ];
  }
}
