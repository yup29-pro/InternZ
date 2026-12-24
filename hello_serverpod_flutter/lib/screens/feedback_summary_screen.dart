import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'live_voice_interview_screen.dart';

/// Feedback Summary screen matching Stitch's "13. Feedback Summary" design.
class FeedbackSummaryScreen extends StatefulWidget {
  const FeedbackSummaryScreen({
    super.key,
    required this.roleTitle,
    this.difficulty = 'Medium',
    this.answers = const [],
    this.existingSessionId,
    this.existingScore,
  });

  final String roleTitle;
  final String difficulty;
  final List<RecordedAnswer> answers;
  final int? existingSessionId;
  final int? existingScore;

  @override
  State<FeedbackSummaryScreen> createState() => _FeedbackSummaryScreenState();
}

class _FeedbackSummaryScreenState extends State<FeedbackSummaryScreen>
    with SingleTickerProviderStateMixin {
  static const List<String> _analyzingMessages = [
    'Reviewing your spoken answers...',
    'Checking technical depth & clarity...',
    'Scoring against role requirements...',
    'Calculating XP & readiness boost...',
  ];

  bool _loading = true;
  int _overallScore = 0;
  List<AnswerFeedback> _feedbacks = [];
  String? _error;
  int _msgIndex = 0;
  Timer? _msgTimer;
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
    _msgTimer = Timer.periodic(const Duration(milliseconds: 1200), (_) {
      if (mounted && _loading) {
        setState(() {
          _msgIndex = (_msgIndex + 1) % _analyzingMessages.length;
        });
      }
    });
    _evaluateSession();
  }

  @override
  void dispose() {
    _msgTimer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _evaluateSession() async {
    if (widget.existingSessionId != null) {
      try {
        final existing = await client.interview.getSessionFeedback(
          widget.existingSessionId!,
        );
        if (!mounted) return;
        setState(() {
          _feedbacks = existing;
          _overallScore = widget.existingScore ?? 0;
          _loading = false;
        });
      } catch (e) {
        if (!mounted) return;
        setState(() {
          _error = '$e';
          _loading = false;
        });
      }
      return;
    }

    try {
      final session = await client.interview.startSession(
        widget.roleTitle,
        widget.difficulty,
      );
      final sessionId = session.id;
      if (sessionId == null) {
        throw Exception('Missing session ID');
      }

      final results = <AnswerFeedback>[];
      for (final ans in widget.answers) {
        if (ans.skipped || ans.transcript.trim().isEmpty) continue;
        final fb = await client.interview.submitAnswer(
          sessionId,
          ans.question,
          ans.transcript,
        );
        results.add(fb);
      }

      final finished = await client.interview.finishSession(sessionId);
      if (!mounted) return;
      setState(() {
        _feedbacks = results;
        _overallScore = finished.overallScore;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _loading
            ? Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.pageMargin,
                  vertical: AppSpacing.gutterXl,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _pulseController,
                      builder: (_, __) {
                        final t = _pulseController.value;
                        return SizedBox(
                          width: 120,
                          height: 120,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Transform.scale(
                                scale: 0.92 + (t * 0.14),
                                child: Container(
                                  width: 112,
                                  height: 112,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.violet
                                          .withValues(alpha: 0.35),
                                      width: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 84,
                                height: 84,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.surface,
                                  border: Border.all(
                                    color: AppColors.lime,
                                    width: 2,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(4, (i) {
                                    final h = 12 +
                                        18 * ((t + i * 0.25) % 1.0);
                                    return Container(
                                      width: 4,
                                      height: h,
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: i.isEven
                                            ? AppColors.lime
                                            : AppColors.violet,
                                        borderRadius: BorderRadius.circular(
                                          AppSpacing.radiusFull,
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    Text(
                      'Evaluating Session',
                      style: AppTypography.headlineMd(),
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Text(
                      'Reviewing ${widget.roleTitle} mock · ${widget.answers.length} questions',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMd(color: AppColors.muted),
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.gutterLg),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: List.generate(_analyzingMessages.length, (i) {
                          final done = i < _msgIndex;
                          final active = i == _msgIndex;
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: i < _analyzingMessages.length - 1
                                  ? AppSpacing.gutterMd
                                  : 0,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  done
                                      ? Icons.check_circle
                                      : active
                                          ? Icons.radio_button_checked
                                          : Icons.radio_button_unchecked,
                                  size: 18,
                                  color: done
                                      ? AppColors.lime
                                      : active
                                          ? AppColors.violet
                                          : AppColors.muted,
                                ),
                                const SizedBox(width: AppSpacing.gutterMd),
                                Expanded(
                                  child: Text(
                                    _analyzingMessages[i],
                                    style: AppTypography.bodyMd(
                                      color: (done || active)
                                          ? AppColors.text
                                          : AppColors.muted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.pageMargin,
                        vertical: AppSpacing.gutterXl,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'SESSION COMPLETE · ${widget.roleTitle.toUpperCase()}',
                            style: AppTypography.monoSm(color: AppColors.lime),
                          ),
                          const SizedBox(height: AppSpacing.gutterLg),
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
                                SizedBox(
                                  width: 80,
                                  height: 80,
                                  child: CustomPaint(
                                    painter: _ScoreRingPainter(
                                      progress:
                                          (_overallScore.clamp(0, 100)) / 100,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '$_overallScore%',
                                        style: AppTypography.titleMd(
                                          color: AppColors.lime,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.gutterLg),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Overall Score',
                                        style: AppTypography.titleMd(),
                                      ),
                                      const SizedBox(height: AppSpacing.gutterSm),
                                      Wrap(
                                        spacing: AppSpacing.gutterSm,
                                        runSpacing: AppSpacing.gutterSm,
                                        children: [
                                          _StatChip(
                                            label: _overallScore == 0
                                                ? '+0 XP'
                                                : '+${20 + (_overallScore ~/ 2)} XP',
                                            color: AppColors.lime,
                                          ),
                                          const _StatChip(
                                            label: 'Readiness updated',
                                            color: AppColors.violet,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (_error != null) ...[
                            const SizedBox(height: AppSpacing.gutterMd),
                            Text(
                              'Could not reach server: $_error',
                              style: AppTypography.bodyMd(
                                color: AppColors.error,
                              ),
                            ),
                          ],
                          const SizedBox(height: AppSpacing.gutterXl),
                          Text(
                            'Answer breakdown',
                            style: AppTypography.titleMd(),
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          if (_feedbacks.isEmpty)
                            Text(
                              'No spoken answers were recorded in this session.',
                              style: AppTypography.bodyMd(
                                color: AppColors.muted,
                              ),
                            )
                          else
                            ..._feedbacks.map(
                              (item) => Container(
                                margin: const EdgeInsets.only(
                                  bottom: AppSpacing.gutterMd,
                                ),
                                padding:
                                    const EdgeInsets.all(AppSpacing.gutterLg),
                                decoration: BoxDecoration(
                                  color: AppColors.surface,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.radiusMd,
                                  ),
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
                                            item.question,
                                            style: AppTypography.titleMd(),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: AppSpacing.gutterSm,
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
                                            '${item.score}%',
                                            style: AppTypography.monoSm(
                                              color: AppColors.onLime,
                                            ).copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: AppSpacing.gutterSm),
                                    Text(
                                      'You said: "${item.transcript}"',
                                      style: AppTypography.labelSm(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                    const SizedBox(height: AppSpacing.gutterMd),
                                    Text(
                                      'Strengths',
                                      style: AppTypography.labelSm(
                                        color: AppColors.lime,
                                      ),
                                    ),
                                    Text(
                                      item.strengths,
                                      style: AppTypography.bodyMd(),
                                    ),
                                    const SizedBox(height: AppSpacing.gutterSm),
                                    Text(
                                      'Improve',
                                      style: AppTypography.labelSm(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                    Text(
                                      item.improve,
                                      style: AppTypography.bodyMd(
                                        color: AppColors.muted,
                                      ),
                                    ),
                                    ExpansionTile(
                                      tilePadding: EdgeInsets.zero,
                                      title: Text(
                                        'Better answer',
                                        style: AppTypography.labelSm(
                                          color: AppColors.violet,
                                        ),
                                      ),
                                      children: [
                                        Text(
                                          item.betterAnswer,
                                          style: AppTypography.bodyMd(
                                            color: AppColors.muted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.pageMargin,
                      AppSpacing.gutterSm,
                      AppSpacing.pageMargin,
                      AppSpacing.gutterXl,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.text,
                              side: const BorderSide(color: AppColors.border),
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              shape: const StadiumBorder(),
                            ),
                            child: Text(
                              'Back to Train',
                              style: AppTypography.labelLg(),
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.gutterMd),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute<void>(
                                  builder: (_) => LiveVoiceInterviewScreen(
                                    roleTitle: widget.roleTitle,
                                    difficulty: widget.difficulty,
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.lime,
                              foregroundColor: AppColors.onLime,
                              elevation: 0,
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14),
                              shape: const StadiumBorder(),
                            ),
                            child: Text(
                              'Practice again',
                              style: AppTypography.labelLg(
                                color: AppColors.onLime,
                              ),
                            ),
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

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterSm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: AppTypography.monoSm(color: color),
      ),
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  const _ScoreRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 6.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.border
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = AppColors.lime
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_ScoreRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
