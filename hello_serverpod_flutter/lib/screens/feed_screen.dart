import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'job_detail_screen.dart';

/// UI-facing internship model mapped from Serverpod [Job].
class JobListing {
  const JobListing({
    required this.id,
    required this.role,
    required this.company,
    required this.location,
    required this.workMode,
    required this.postedAgo,
    required this.stipend,
    required this.duration,
    required this.matchPercent,
    required this.matchedSkills,
    required this.missingSkills,
    required this.description,
    required this.highlights,
    this.applyUrl,
  });

  factory JobListing.fromJob(Job job) {
    return JobListing(
      id: '${job.id ?? 0}',
      role: job.role,
      company: job.company,
      location: job.location,
      workMode: job.workMode,
      postedAgo: job.postedAgo,
      stipend: job.stipend,
      duration: job.duration,
      matchPercent: 92,
      matchedSkills: job.requiredSkills,
      missingSkills: const [],
      description: job.description,
      highlights: const [],
      applyUrl: job.applyUrl,
    );
  }

  final String id;
  final String role;
  final String company;
  final String location;
  final String workMode;
  final String postedAgo;
  final String stipend;
  final String duration;
  final int matchPercent;
  final List<String> matchedSkills;
  final List<String> missingSkills;
  final String description;
  final List<String> highlights;
  final String? applyUrl;
}

/// Feed screen matching Stitch's "9. Feed — Internships" design.
class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final _searchController = TextEditingController();
  String _selectedLocation = 'All India';
  String _selectedStipend = 'Any';
  String _selectedPosted = 'Any time';
  List<JobListing> _jobs = [];
  final Set<String> _savedIds = {};
  final Set<String> _appliedIds = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadFeed();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadFeed() async {
    try {
      final results = await Future.wait([
        client.jobs.getJobs(),
        client.jobs.getApplications(),
      ]);
      final jobs = results[0] as List<Job>;
      final apps = results[1] as List<Application>;
      if (!mounted) return;
      setState(() {
        _jobs = jobs.map(JobListing.fromJob).toList();
        _savedIds
          ..clear()
          ..addAll(
            apps
                .where((a) => a.status.toLowerCase() == 'saved')
                .map((a) => '${a.jobId}'),
          );
        _appliedIds
          ..clear()
          ..addAll(
            apps
                .where((a) {
                  final s = a.status.toLowerCase();
                  return s == 'applied' || s == 'interview' || s == 'offer';
                })
                .map((a) => '${a.jobId}'),
          );
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  int? _extractMonthlyInr(String stipend) {
    final lower = stipend.toLowerCase();
    if (lower.contains('hr') ||
        lower.contains('hour') ||
        lower.contains('\$') ||
        lower.contains('competitive') ||
        lower.contains('unpaid') ||
        lower.contains('not specified')) {
      return null;
    }
    final digits = stipend.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digits);
  }

  int _parseDaysAgo(String postedAgo) {
    final lower = postedAgo.toLowerCase();
    if (lower.contains('h') ||
        lower.contains('today') ||
        lower.contains('just') ||
        lower.contains('recently')) {
      return 0;
    }
    final match = RegExp(r'(\d+)').firstMatch(lower);
    if (match == null) return 999;
    final n = int.tryParse(match.group(1)!) ?? 999;
    if (lower.contains('w')) return n * 7;
    if (lower.contains('mo')) return n * 30;
    return n;
  }

  List<JobListing> get _filteredJobs {
    final query = _searchController.text.trim().toLowerCase();
    return _jobs.where((job) {
      if (_selectedLocation != 'All India') {
        if (_selectedLocation == 'Remote (India)') {
          if (job.workMode.toLowerCase() != 'remote' &&
              !job.location.toLowerCase().contains('remote')) {
            return false;
          }
        } else if (!job.location
            .toLowerCase()
            .contains(_selectedLocation.toLowerCase())) {
          return false;
        }
      }

      if (_selectedStipend != 'Any') {
        final amount = _extractMonthlyInr(job.stipend);
        if (_selectedStipend == '₹10k+/mo' &&
            (amount == null || amount < 10000)) {
          return false;
        }
        if (_selectedStipend == '₹20k+/mo' &&
            (amount == null || amount < 20000)) {
          return false;
        }
        if (_selectedStipend == '₹30k+/mo' &&
            (amount == null || amount < 30000)) {
          return false;
        }
        if (_selectedStipend == 'Unpaid' && amount != null && amount > 0) {
          return false;
        }
      }

      if (_selectedPosted != 'Any time') {
        final days = _parseDaysAgo(job.postedAgo);
        if (_selectedPosted == 'Last 24 hours' && days > 1) return false;
        if (_selectedPosted == 'Last 3 days' && days > 3) return false;
        if (_selectedPosted == 'Last 7 days' && days > 7) return false;
        if (_selectedPosted == 'Last 30 days' && days > 30) return false;
      }

      if (query.isEmpty) return true;
      return job.role.toLowerCase().contains(query) ||
          job.company.toLowerCase().contains(query) ||
          job.location.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _openLocationSheet() async {
    const options = [
      'All India',
      'Remote (India)',
      'Bengaluru',
      'Hyderabad',
      'Mumbai',
      'Pune',
      'Delhi NCR',
      'Chennai',
    ];
    final customCtrl = TextEditingController();
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.pageMargin,
          AppSpacing.pageMargin,
          AppSpacing.pageMargin,
          MediaQuery.of(sheetContext).viewInsets.bottom + AppSpacing.gutterLg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Location', style: AppTypography.titleMd()),
            const SizedBox(height: AppSpacing.gutterMd),
            Wrap(
              spacing: AppSpacing.gutterSm,
              runSpacing: AppSpacing.gutterSm,
              children: options.map((loc) {
                final active = loc == _selectedLocation;
                return ChoiceChip(
                  label: Text(loc),
                  selected: active,
                  selectedColor: AppColors.lime,
                  backgroundColor: AppColors.surfaceContainer,
                  labelStyle: AppTypography.labelSm(
                    color: active ? AppColors.onLime : AppColors.text,
                  ),
                  onSelected: (_) => Navigator.of(sheetContext).pop(loc),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: customCtrl,
                    style: AppTypography.bodyMd(),
                    decoration: InputDecoration(
                      hintText: 'Custom city (e.g. Jaipur)',
                      hintStyle: AppTypography.bodyMd(color: AppColors.muted),
                      filled: true,
                      fillColor: AppColors.background,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        borderSide: const BorderSide(color: AppColors.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        borderSide: const BorderSide(color: AppColors.lime),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                ElevatedButton(
                  onPressed: () {
                    final val = customCtrl.text.trim();
                    if (val.isNotEmpty) {
                      Navigator.of(sheetContext).pop(val);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lime,
                    foregroundColor: AppColors.onLime,
                    elevation: 0,
                  ),
                  child: const Text('Apply'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    if (picked != null) setState(() => _selectedLocation = picked);
  }

  Future<void> _openStipendSheet() async {
    const options = [
      'Any',
      '₹10k+/mo',
      '₹20k+/mo',
      '₹30k+/mo',
      'Unpaid',
    ];
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Stipend (INR)', style: AppTypography.titleMd()),
            const SizedBox(height: AppSpacing.gutterMd),
            Wrap(
              spacing: AppSpacing.gutterSm,
              runSpacing: AppSpacing.gutterSm,
              children: options.map((opt) {
                final active = opt == _selectedStipend;
                return ChoiceChip(
                  label: Text(opt),
                  selected: active,
                  selectedColor: AppColors.lime,
                  backgroundColor: AppColors.surfaceContainer,
                  labelStyle: AppTypography.labelSm(
                    color: active ? AppColors.onLime : AppColors.text,
                  ),
                  onSelected: (_) => Navigator.of(sheetContext).pop(opt),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
          ],
        ),
      ),
    );
    if (picked != null) setState(() => _selectedStipend = picked);
  }

  Future<void> _openPostedSheet() async {
    const options = [
      'Any time',
      'Last 24 hours',
      'Last 3 days',
      'Last 7 days',
      'Last 30 days',
    ];
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Posted', style: AppTypography.titleMd()),
            const SizedBox(height: AppSpacing.gutterMd),
            Wrap(
              spacing: AppSpacing.gutterSm,
              runSpacing: AppSpacing.gutterSm,
              children: options.map((opt) {
                final active = opt == _selectedPosted;
                return ChoiceChip(
                  label: Text(opt),
                  selected: active,
                  selectedColor: AppColors.lime,
                  backgroundColor: AppColors.surfaceContainer,
                  labelStyle: AppTypography.labelSm(
                    color: active ? AppColors.onLime : AppColors.text,
                  ),
                  onSelected: (_) => Navigator.of(sheetContext).pop(opt),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.gutterLg),
          ],
        ),
      ),
    );
    if (picked != null) setState(() => _selectedPosted = picked);
  }

  Future<void> _toggleSave(JobListing job) async {
    final wasSaved = _savedIds.contains(job.id);
    setState(() {
      if (wasSaved) {
        _savedIds.remove(job.id);
      } else {
        _savedIds.add(job.id);
      }
    });

    final parsedId = int.tryParse(job.id);
    if (parsedId == null || wasSaved) return;
    try {
      await client.jobs.saveApplication(parsedId, 'saved');
    } catch (e) {
      if (!mounted) return;
      setState(() => _savedIds.remove(job.id));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not save job: $e',
            style: AppTypography.bodyMd(color: AppColors.text),
          ),
          backgroundColor: AppColors.surfaceContainerHigh,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final jobs = _filteredJobs;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.pageMargin,
              AppSpacing.gutterXl,
              AppSpacing.pageMargin,
              AppSpacing.gutterMd,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Internships', style: AppTypography.headlineLg()),
                const SizedBox(height: AppSpacing.gutterMd),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: AppTypography.bodyMd(),
                  decoration: InputDecoration(
                    hintText: 'Search roles, companies, skills...',
                    hintStyle: AppTypography.bodyMd(color: AppColors.muted),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.muted,
                      size: 20,
                    ),
                    filled: true,
                    fillColor: AppColors.surface,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.gutterLg,
                      vertical: AppSpacing.gutterMd,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      borderSide: const BorderSide(color: AppColors.border),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      borderSide:
                          const BorderSide(color: AppColors.lime, width: 1.5),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.pageMargin,
            ),
            child: Row(
              children: [
                Expanded(
                  child: _FilterChipButton(
                    label: _selectedLocation == 'All India'
                        ? 'Location'
                        : _selectedLocation,
                    active: _selectedLocation != 'All India',
                    onTap: _openLocationSheet,
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: _FilterChipButton(
                    label:
                        _selectedStipend == 'Any' ? 'Stipend' : _selectedStipend,
                    active: _selectedStipend != 'Any',
                    onTap: _openStipendSheet,
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: _FilterChipButton(
                    label: _selectedPosted == 'Any time'
                        ? 'Posted'
                        : _selectedPosted,
                    active: _selectedPosted != 'Any time',
                    onTap: _openPostedSheet,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.lime),
                  )
                : jobs.isEmpty
                    ? Center(
                        child: Text(
                          'No internships match your current filters.',
                          style: AppTypography.bodyMd(color: AppColors.muted),
                        ),
                      )
                    : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageMargin,
                      AppSpacing.gutterXs,
                      AppSpacing.pageMargin,
                      AppSpacing.gutterXl,
                    ),
                    itemCount: jobs.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(height: AppSpacing.gutterMd),
                    itemBuilder: (context, index) {
                      final job = jobs[index];
                      final isSaved = _savedIds.contains(job.id);
                      return GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => JobDetailScreen(
                                job: job,
                                isSaved: isSaved,
                                isApplied: _appliedIds.contains(job.id),
                                onToggleSave: () => _toggleSave(job),
                                onApplied: () =>
                                    setState(() => _appliedIds.add(job.id)),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${job.company.toUpperCase()} · ${job.postedAgo.toUpperCase()}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTypography.monoSm(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppSpacing.gutterSm,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColors.lime,
                                          borderRadius: BorderRadius.circular(
                                            AppSpacing.radiusFull,
                                          ),
                                        ),
                                        child: Text(
                                          '${job.matchPercent}%',
                                          style: AppTypography.monoSm(
                                            color: AppColors.onLime,
                                          ).copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: AppSpacing.gutterSm),
                                      GestureDetector(
                                        onTap: () => _toggleSave(job),
                                        child: Icon(
                                          isSaved
                                              ? Icons.bookmark
                                              : Icons.bookmark_border,
                                          color: isSaved
                                              ? AppColors.lime
                                              : AppColors.muted,
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.gutterSm),
                              Text(job.role, style: AppTypography.titleMd()),
                              const SizedBox(height: AppSpacing.gutterXs),
                              Text(
                                '${job.location} · ${job.workMode} · ${job.stipend}',
                                style: AppTypography.bodyMd(
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gutterSm,
          vertical: AppSpacing.gutterSm,
        ),
        decoration: BoxDecoration(
          color: active ? AppColors.lime : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(
            color: active ? AppColors.lime : AppColors.border,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.labelSm(
            color: active ? AppColors.onLime : AppColors.text,
          ),
        ),
      ),
    );
  }
}
