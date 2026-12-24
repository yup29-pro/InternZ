import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'feed_screen.dart';
import 'feedback_summary_screen.dart';
import 'job_detail_screen.dart';
import 'live_voice_interview_screen.dart';

/// Train — Voice Mock Home matching the dark Mono + Lime design.
class TrainScreen extends StatefulWidget {
  const TrainScreen({super.key});

  @override
  State<TrainScreen> createState() => TrainScreenState();
}

class TrainScreenState extends State<TrainScreen> {
  static const List<String> _difficulties = ['Easy', 'Medium', 'Hard'];
  static const List<int> _questionCounts = [3, 5, 8];

  List<String> _topics = ['Software Engineer', 'Flutter', 'React'];
  String _selectedTopic = 'Software Engineer';
  String _selectedDifficulty = 'Medium';
  int _selectedCount = 5;

  List<Job> _savedJobs = [];
  List<InterviewSession> _pastSessions = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadTrainData();
  }

  Future<void> reload() => _loadTrainData();

  Future<void> _loadTrainData() async {
    try {
      final results = await Future.wait([
        client.profile.getProfile(),
        client.jobs.getApplications(),
        client.jobs.getJobs(),
        client.interview.getSessions(),
      ]);

      final profile = results[0] as UserProfile?;
      final apps = results[1] as List<Application>;
      final jobs = results[2] as List<Job>;
      final sessions = results[3] as List<InterviewSession>;

      final dynamicTopics = <String>{
        if (profile != null) ...profile.targetRoles,
        if (profile != null) ...profile.skills,
      }.where((t) => t.trim().isNotEmpty).toList();

      final jobsById = {
        for (final j in jobs)
          if (j.id != null) j.id!: j,
      };
      final savedOrApplied = apps
          .where((a) => a.status.toLowerCase() == 'saved')
          .map((a) => jobsById[a.jobId])
          .whereType<Job>()
          .toList();

      if (!mounted) return;
      setState(() {
        if (dynamicTopics.isNotEmpty) {
          _topics = dynamicTopics;
          if (!_topics.contains(_selectedTopic)) {
            _selectedTopic = _topics.first;
          }
        }
        _savedJobs = savedOrApplied;
        _pastSessions = sessions;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _addCustomTopic() async {
    final ctrl = TextEditingController();
    final added = await showDialog<String>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppColors.border),
        ),
        title: Text('Add custom topic', style: AppTypography.titleMd()),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          style: AppTypography.bodyMd(),
          decoration: InputDecoration(
            hintText: 'e.g. DSA, System Design, Data Analyst',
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
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: Text(
              'Cancel',
              style: AppTypography.labelLg(color: AppColors.muted),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final val = ctrl.text.trim();
              if (val.isNotEmpty) Navigator.of(dialogCtx).pop(val);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lime,
              foregroundColor: AppColors.onLime,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Add',
              style: AppTypography.labelLg(color: AppColors.onLime),
            ),
          ),
        ],
      ),
    );

    if (added != null && added.isNotEmpty) {
      setState(() {
        if (!_topics.contains(added)) _topics.add(added);
        _selectedTopic = added;
      });
    }
  }

  void _startInterview({required String roleTitle}) {
    Navigator.of(context)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => LiveVoiceInterviewScreen(
              roleTitle: roleTitle,
              difficulty: _selectedDifficulty,
              totalQuestions: _selectedCount,
            ),
          ),
        )
        .then((_) => _loadTrainData());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: _loading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.lime),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageMargin,
                vertical: AppSpacing.gutterXl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Train', style: AppTypography.headlineLg()),
                  const SizedBox(height: AppSpacing.gutterXs),
                  Text(
                    'Voice mock interviews tailored to your profile.',
                    style: AppTypography.bodyMd(color: AppColors.muted),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text(
                    'PRACTICE FOR YOUR ROLES',
                    style: AppTypography.monoSm(color: AppColors.muted),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  Wrap(
                    spacing: AppSpacing.gutterSm,
                    runSpacing: AppSpacing.gutterSm,
                    children: [
                      ..._topics.map((topic) {
                        final active = topic == _selectedTopic;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedTopic = topic),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.gutterMd,
                              vertical: AppSpacing.gutterSm,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  active ? AppColors.lime : AppColors.surface,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusFull,
                              ),
                              border: Border.all(
                                color:
                                    active ? AppColors.lime : AppColors.border,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (active) ...[
                                  const Icon(
                                    Icons.check,
                                    size: 14,
                                    color: AppColors.onLime,
                                  ),
                                  const SizedBox(width: 4),
                                ],
                                Text(
                                  topic,
                                  style: AppTypography.labelSm(
                                    color: active
                                        ? AppColors.onLime
                                        : AppColors.text,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                      ActionChip(
                        onPressed: _addCustomTopic,
                        backgroundColor: AppColors.surfaceContainer,
                        side: const BorderSide(color: AppColors.border),
                        shape: const StadiumBorder(),
                        label: Text(
                          '+ Add custom topic',
                          style: AppTypography.labelSm(color: AppColors.lime),
                        ),
                      ),
                    ],
                  ),
                  if (_savedJobs.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.gutterXl),
                    Text(
                      'SAVED FROM FEED',
                      style: AppTypography.monoSm(color: AppColors.muted),
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    ..._savedJobs.map(
                      (job) => GestureDetector(
                        onTap: () {
                          Navigator.of(context)
                              .push(
                                MaterialPageRoute<void>(
                                  builder: (_) => JobDetailScreen(
                                    job: JobListing.fromJob(job),
                                    isSaved: true,
                                    onToggleSave: () {},
                                  ),
                                ),
                              )
                              .then((_) => _loadTrainData());
                        },
                        child: Container(
                          margin: const EdgeInsets.only(
                            bottom: AppSpacing.gutterSm,
                          ),
                          padding: const EdgeInsets.all(AppSpacing.gutterMd),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusMd),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: AppColors.surfaceContainerHigh,
                                child: Text(
                                  job.company.isNotEmpty
                                      ? job.company[0].toUpperCase()
                                      : 'I',
                                  style: AppTypography.labelLg(
                                    color: AppColors.lime,
                                  ),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.gutterMd),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      job.company,
                                      style: AppTypography.titleMd(),
                                    ),
                                    Text(
                                      job.role,
                                      style: AppTypography.bodyMd(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${job.location} · ${job.workMode}',
                                      style: AppTypography.monoSm(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(
                                Icons.bookmark,
                                color: AppColors.lime,
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.gutterXl),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.gutterLg),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Session Setup', style: AppTypography.titleMd()),
                        const SizedBox(height: AppSpacing.gutterMd),
                        Text(
                          'Difficulty',
                          style: AppTypography.labelSm(color: AppColors.muted),
                        ),
                        const SizedBox(height: AppSpacing.gutterSm),
                        Row(
                          children: _difficulties.map((diff) {
                            final active = diff == _selectedDifficulty;
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  right: AppSpacing.gutterSm,
                                ),
                                child: _ChoicePill(
                                  label: diff,
                                  active: active,
                                  onTap: () =>
                                      setState(() => _selectedDifficulty = diff),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: AppSpacing.gutterMd),
                        Text(
                          'Question count',
                          style: AppTypography.labelSm(color: AppColors.muted),
                        ),
                        const SizedBox(height: AppSpacing.gutterSm),
                        Row(
                          children: _questionCounts.map((count) {
                            final active = count == _selectedCount;
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  right: AppSpacing.gutterSm,
                                ),
                                child: _ChoicePill(
                                  label: '$count Qs',
                                  active: active,
                                  onTap: () =>
                                      setState(() => _selectedCount = count),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: AppSpacing.gutterMd),
                        Text(
                          '$_selectedCount scenario questions on $_selectedTopic',
                          style: AppTypography.labelSm(color: AppColors.muted),
                        ),
                        const SizedBox(height: AppSpacing.gutterMd),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () =>
                                _startInterview(roleTitle: _selectedTopic),
                            icon: const Icon(Icons.mic, size: 18),
                            label: Text(
                              'Start Voice Interview →',
                              style: AppTypography.labelLg(
                                color: AppColors.onViolet,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.violet,
                              foregroundColor: AppColors.onViolet,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: const StadiumBorder(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text(
                    'PAST SESSIONS',
                    style: AppTypography.monoSm(color: AppColors.muted),
                  ),
                  const SizedBox(height: AppSpacing.gutterSm),
                  if (_pastSessions.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.gutterLg),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.assignment_outlined,
                            color: AppColors.muted,
                            size: 20,
                          ),
                          const SizedBox(width: AppSpacing.gutterMd),
                          Expanded(
                            child: Text(
                              'No completed sessions yet — finish your first mock above to track scores here.',
                              style:
                                  AppTypography.bodyMd(color: AppColors.muted),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ..._pastSessions.map(
                      (session) => GestureDetector(
                        onTap: session.id == null
                            ? null
                            : () {
                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => FeedbackSummaryScreen(
                                      roleTitle: session.roleTitle,
                                      difficulty: session.difficulty,
                                      existingSessionId: session.id,
                                      existingScore: session.overallScore,
                                    ),
                                  ),
                                );
                              },
                        child: Container(
                        margin: const EdgeInsets.only(
                          bottom: AppSpacing.gutterSm,
                        ),
                        padding: const EdgeInsets.all(AppSpacing.gutterMd),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${session.roleTitle} · ${session.difficulty}',
                                style: AppTypography.bodyMd(),
                              ),
                            ),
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
                                '${session.overallScore}%',
                                style: AppTypography.monoSm(
                                  color: AppColors.onLime,
                                ).copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    ),
                ],
              ),
            ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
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
          horizontal: AppSpacing.gutterMd,
          vertical: AppSpacing.gutterSm,
        ),
        decoration: BoxDecoration(
          color: active ? AppColors.lime : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(
            color: active ? AppColors.lime : AppColors.border,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTypography.labelSm(
            color: active ? AppColors.onLime : AppColors.text,
          ),
        ),
      ),
    );
  }
}
