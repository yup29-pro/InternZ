import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'feed_screen.dart';
import 'live_voice_interview_screen.dart';

/// Job Detail screen matching Stitch's "10. Job Detail — Product Design Intern".
class JobDetailScreen extends StatefulWidget {
  const JobDetailScreen({
    super.key,
    required this.job,
    required this.isSaved,
    required this.onToggleSave,
    this.isApplied = false,
    this.onApplied,
  });

  final JobListing job;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final bool isApplied;
  final VoidCallback? onApplied;

  @override
  State<JobDetailScreen> createState() => _JobDetailScreenState();
}

class _JobDetailScreenState extends State<JobDetailScreen> {
  late bool _saved;
  late bool _hasApplied;

  @override
  void initState() {
    super.initState();
    _saved = widget.isSaved;
    _hasApplied = widget.isApplied;
  }

  String _formatDescription(String raw) {
    final normalized = raw
        .replaceAll('\r\n', '\n')
        .split('\n')
        .map((line) => line.trimLeft())
        .join('\n')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .trim();
    return normalized;
  }

  void _showStub(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: AppTypography.bodyMd(color: AppColors.text),
        ),
        backgroundColor: AppColors.surfaceContainerHigh,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final job = widget.job;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pageMargin,
                AppSpacing.gutterMd,
                AppSpacing.pageMargin,
                AppSpacing.gutterMd,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CircleIconButton(
                    icon: Icons.arrow_back,
                    color: AppColors.text,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  _CircleIconButton(
                    icon: _saved ? Icons.bookmark : Icons.bookmark_border,
                    color: _saved ? AppColors.lime : AppColors.text,
                    onTap: () async {
                      setState(() => _saved = !_saved);
                      widget.onToggleSave();
                      final parsedId = int.tryParse(job.id);
                      if (parsedId != null && _saved) {
                        try {
                          await client.jobs.saveApplication(parsedId, 'saved');
                        } catch (_) {}
                      }
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageMargin,
                  0,
                  AppSpacing.pageMargin,
                  AppSpacing.gutterXl,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${job.company.toUpperCase()} · POSTED ${job.postedAgo.toUpperCase()}',
                                      style: AppTypography.monoSm(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.gutterXs),
                                    Text(
                                      job.role,
                                      style: AppTypography.headlineMd(),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.gutterSm),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: AppSpacing.gutterMd,
                                  vertical: AppSpacing.gutterXs,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.lime,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusFull,
                                  ),
                                ),
                                child: Text(
                                  '${job.matchPercent}% match',
                                  style: AppTypography.monoSm(
                                    color: AppColors.onLime,
                                  ).copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          const Divider(color: AppColors.border, height: 1),
                          const SizedBox(height: AppSpacing.gutterMd),
                          Wrap(
                            spacing: AppSpacing.gutterSm,
                            runSpacing: AppSpacing.gutterSm,
                            children: [
                              _MetaPill(label: job.workMode),
                              _MetaPill(label: job.stipend),
                              _MetaPill(
                                label: job.duration,
                                muted: true,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    Text(
                      'SKILLS',
                      style: AppTypography.monoSm(color: AppColors.muted),
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    Wrap(
                      spacing: AppSpacing.gutterSm,
                      runSpacing: AppSpacing.gutterSm,
                      children: [
                        ...job.matchedSkills.map(
                          (skill) => _SkillBadge(
                            label: skill,
                            matched: true,
                          ),
                        ),
                        ...job.missingSkills.map(
                          (skill) => _SkillBadge(
                            label: skill,
                            matched: false,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    Text(
                      'DESCRIPTION',
                      style: AppTypography.monoSm(color: AppColors.muted),
                    ),
                    const SizedBox(height: AppSpacing.gutterMd),
                    Container(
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
                          Text(
                            _formatDescription(job.description),
                            style: AppTypography.bodyMd(),
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          ...job.highlights.map(
                            (point) => Padding(
                              padding: const EdgeInsets.only(
                                bottom: AppSpacing.gutterSm,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 6,
                                    height: 6,
                                    margin: const EdgeInsets.only(top: 7),
                                    decoration: const BoxDecoration(
                                      color: AppColors.lime,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.gutterSm),
                                  Expanded(
                                    child: Text(
                                      point,
                                      style: AppTypography.bodyMd(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.pageMargin,
                vertical: AppSpacing.gutterMd,
              ),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => LiveVoiceInterviewScreen(
                              roleTitle: job.role,
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.mic, size: 18),
                      label: Text(
                        'Practice for this role',
                        style: AppTypography.labelSm(color: AppColors.onViolet),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.violet,
                        foregroundColor: AppColors.onViolet,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.gutterMd,
                        ),
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  ElevatedButton(
                    onPressed: () async {
                      if (!_hasApplied) {
                        final parsedId = int.tryParse(job.id);
                        if (parsedId != null) {
                          try {
                            await client.jobs.saveApplication(
                              parsedId,
                              'applied',
                            );
                          } catch (_) {}
                        }
                        if (mounted) {
                          setState(() => _hasApplied = true);
                          widget.onApplied?.call();
                        }
                      }
                      final rawUrl = job.applyUrl?.trim() ?? '';
                      final validUrl = rawUrl.startsWith('http://') ||
                          rawUrl.startsWith('https://');
                      if (!validUrl) {
                        if (!context.mounted) return;
                        _showStub(
                          'Direct application link unavailable for this listing',
                        );
                        return;
                      }
                      final launched = await launchUrl(
                        Uri.parse(rawUrl),
                        mode: LaunchMode.externalApplication,
                      );
                      if (!launched && context.mounted) {
                        _showStub(
                          'Direct application link unavailable for this listing',
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _hasApplied
                          ? AppColors.surfaceContainerHigh
                          : AppColors.lime,
                      foregroundColor:
                          _hasApplied ? AppColors.lime : AppColors.onLime,
                      side: _hasApplied
                          ? const BorderSide(color: AppColors.lime)
                          : BorderSide.none,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterXl,
                        vertical: AppSpacing.gutterMd,
                      ),
                      shape: const StadiumBorder(),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_hasApplied) ...[
                          const Icon(
                            Icons.check_circle_outline,
                            size: 16,
                            color: AppColors.lime,
                          ),
                          const SizedBox(width: 6),
                        ],
                        Text(
                          _hasApplied ? 'Applied' : 'Apply',
                          style: AppTypography.labelLg(
                            color:
                                _hasApplied ? AppColors.lime : AppColors.onLime,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.label, this.muted = false});

  final String label;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd,
        vertical: AppSpacing.gutterXs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: AppTypography.monoSm(
          color: muted ? AppColors.muted : AppColors.text,
        ),
      ),
    );
  }
}

class _SkillBadge extends StatelessWidget {
  const _SkillBadge({required this.label, required this.matched});

  final String label;
  final bool matched;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd,
        vertical: AppSpacing.gutterXs,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(
          color: matched ? AppColors.lime : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            matched ? Icons.check : Icons.add,
            size: 16,
            color: matched ? AppColors.lime : AppColors.muted,
          ),
          const SizedBox(width: AppSpacing.gutterXs),
          Text(
            label,
            style: AppTypography.labelSm(
              color: matched ? AppColors.lime : AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
