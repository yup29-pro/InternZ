import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'feed_screen.dart';
import 'job_detail_screen.dart';

/// Application tracker screen with 4 tabs: Saved, Applied, Interview, Offer.
class ApplicationsScreen extends StatefulWidget {
  const ApplicationsScreen({
    super.key,
    this.initialTab = 0,
  });

  final int initialTab;

  @override
  State<ApplicationsScreen> createState() => _ApplicationsScreenState();
}

class _ApplicationsScreenState extends State<ApplicationsScreen>
    with SingleTickerProviderStateMixin {
  static const List<String> _statuses = [
    'Saved',
    'Applied',
    'Interview',
    'Offer',
  ];

  late final TabController _tabController;
  List<Application> _applications = [];
  Map<int, Job> _jobsById = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _statuses.length,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, _statuses.length - 1),
    );
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        client.jobs.getApplications(),
        client.jobs.getJobs(),
      ]);
      final apps = results[0] as List<Application>;
      final jobs = results[1] as List<Job>;
      if (!mounted) return;
      setState(() {
        _applications = apps;
        _jobsById = {
          for (final j in jobs)
            if (j.id != null) j.id!: j,
        };
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _updateStatus(Application app, String newStatus) async {
    try {
      await client.jobs.saveApplication(app.jobId, newStatus.toLowerCase());
      await _loadData();
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text('Applications', style: AppTypography.titleMd()),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.lime,
          labelColor: AppColors.lime,
          unselectedLabelColor: AppColors.muted,
          labelStyle: AppTypography.labelSm(),
          tabs: _statuses.map((s) => Tab(text: s)).toList(),
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.lime),
            )
          : TabBarView(
              controller: _tabController,
              children: _statuses.map((status) {
                final filtered = _applications
                    .where(
                      (a) => a.status.toLowerCase() == status.toLowerCase(),
                    )
                    .toList();

                if (filtered.isEmpty) {
                  return Center(
                    child: Text(
                      'No $status internships yet',
                      style: AppTypography.bodyMd(color: AppColors.muted),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(AppSpacing.pageMargin),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppSpacing.gutterMd),
                  itemBuilder: (context, index) {
                    final app = filtered[index];
                    final job = _jobsById[app.jobId];
                    return GestureDetector(
                      onTap: job == null
                          ? null
                          : () {
                              Navigator.of(context).push(
                                MaterialPageRoute<void>(
                                  builder: (_) => JobDetailScreen(
                                    job: JobListing(
                                      id: '${job.id ?? 0}',
                                      role: job.role,
                                      company: job.company,
                                      location: job.location,
                                      workMode: job.workMode,
                                      postedAgo: job.postedAgo,
                                      stipend: job.stipend,
                                      duration: job.duration,
                                      matchPercent: 90,
                                      matchedSkills: job.requiredSkills,
                                      missingSkills: const [],
                                      description: job.description,
                                      highlights: const [],
                                    ),
                                    isSaved: true,
                                    onToggleSave: () {},
                                  ),
                                ),
                              );
                            },
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.gutterLg),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    job?.role ?? 'Internship #${app.jobId}',
                                    style: AppTypography.titleMd(),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    job == null
                                        ? status
                                        : '${job.company} · ${job.workMode}',
                                    style: AppTypography.bodyMd(
                                      color: AppColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            PopupMenuButton<String>(
                              color: AppColors.surfaceContainer,
                              icon: const Icon(
                                Icons.more_vert,
                                color: AppColors.muted,
                              ),
                              onSelected: (val) => _updateStatus(app, val),
                              itemBuilder: (_) => _statuses
                                  .map(
                                    (s) => PopupMenuItem<String>(
                                      value: s,
                                      child: Text(
                                        'Move to $s',
                                        style: AppTypography.bodyMd(),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
    );
  }
}
