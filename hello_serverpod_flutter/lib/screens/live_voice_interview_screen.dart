import 'dart:async';

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../theme/app_theme.dart';
import 'feedback_summary_screen.dart';

/// Recorded answer for a single interview question.
class RecordedAnswer {
  const RecordedAnswer({
    required this.question,
    required this.transcript,
    required this.skipped,
  });

  final String question;
  final String transcript;
  final bool skipped;
}

/// Live Voice Interview screen matching Stitch's "12. Live Voice Interview".
class LiveVoiceInterviewScreen extends StatefulWidget {
  const LiveVoiceInterviewScreen({
    super.key,
    required this.roleTitle,
    this.difficulty = 'Medium',
    this.totalQuestions = 5,
  });

  final String roleTitle;
  final String difficulty;
  final int totalQuestions;

  @override
  State<LiveVoiceInterviewScreen> createState() =>
      _LiveVoiceInterviewScreenState();
}

class _LiveVoiceInterviewScreenState extends State<LiveVoiceInterviewScreen>
    with SingleTickerProviderStateMixin {
  late final List<String> _questions;

  List<String> _buildQuestions(String topic, String difficulty) {
    final t = topic.toLowerCase();
    if (t.contains('system design')) {
      return [
        'Design a URL shortener or rate limiter at $difficulty scale. How do you handle hot keys?',
        'How would you design a real-time notification feed for millions of users?',
        'Explain database sharding vs. read replicas and when you would choose each.',
        'How do you prevent cascading failures in a distributed microservices setup?',
        'Design a caching layer for an internship job feed. What eviction policy fits best?',
      ];
    }
    if (t.contains('cyber') || t.contains('security')) {
      return [
        'Walk through how you would secure an authentication endpoint against brute-force and token replay.',
        'Explain the difference between symmetric and asymmetric encryption in TLS.',
        'How do you detect and mitigate SQL injection and XSS in a modern web/mobile stack?',
        'What steps would you take during an incident response for a leaked API key?',
        'How do you implement least-privilege access control in a backend API?',
      ];
    }
    if (t.contains('dsa') || t.contains('algorithm')) {
      return [
        'When would you choose a heap over sorting, and what is the time complexity trade-off?',
        'Explain how you detect a cycle in a directed graph and its real-world uses.',
        'How would you design an LRU cache with O(1) get and put operations?',
        'Compare BFS vs. DFS for shortest-path problems on unweighted graphs.',
        'Walk through optimizing a brute-force O(n²) solution using a sliding window or hash map.',
      ];
    }
    if (t.contains('backend') || t.contains('node') || t.contains('sql')) {
      return [
        'How do you design database indexes for a high-read, low-write table?',
        'Explain how connection pooling and transactions prevent race conditions.',
        'How would you structure rate limiting and pagination for a public REST API?',
        'Tell me about a slow query or N+1 problem you debugged and how you fixed it.',
        'What trade-offs do you consider between caching in Postgres vs. Redis?',
      ];
    }
    return [
      'Walk me through a $topic project ($difficulty) where you solved a non-trivial technical challenge.',
      'How do you structure reusable components or modules in $topic so a team can ship faster?',
      'Tell me about a tough bug you debugged in $topic and what you changed afterward.',
      'How do you test and validate edge cases in $topic before shipping to production?',
      'What architectural trade-offs do you consider most important for $topic?',
    ];
  }

  final TextEditingController _transcriptController = TextEditingController();
  final SpeechToText _speech = SpeechToText();
  final List<RecordedAnswer> _recordedAnswers = [];

  late final AnimationController _waveController;
  Timer? _timer;
  int _secondsElapsed = 0;
  int _currentIndex = 0;
  bool _isListening = false;
  bool _speechAvailable = false;
  String _speechStatus = 'initializing';

  @override
  void initState() {
    super.initState();
    _questions = _buildQuestions(widget.roleTitle, widget.difficulty);
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _secondsElapsed++);
    });

    _initSpeech();
  }

  Future<void> _initSpeech() async {
    try {
      final available = await _speech.initialize(
        onStatus: (status) {
          debugPrint('[Speech] onStatus: $status');
          if (!mounted) return;
          setState(() {
            _speechStatus = status;
            _isListening = status == 'listening';
          });
        },
        onError: (error) {
          debugPrint('[Speech] onError: ${error.errorMsg}');
          if (!mounted) return;
          final msg = error.errorMsg;
          final friendly = switch (msg) {
            'error_speech_timeout' => 'Paused (timeout)',
            'error_no_match' => 'No match',
            'error_permission' => 'Mic permission',
            _ => msg,
          };
          setState(() {
            _speechStatus = friendly;
            _isListening = false;
          });
        },
      );
      if (!mounted) return;
      setState(() {
        _speechAvailable = available;
        _speechStatus = available ? 'ready' : 'Speech recognition unavailable';
      });
      if (available) {
        await _startListening();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _speechStatus = 'error: $e';
        _isListening = false;
      });
    }
  }

  Future<void> _startListening() async {
    if (!_speechAvailable) return;
    await _speech.listen(
      onResult: (result) {
        if (!mounted) return;
        setState(() {
          _transcriptController.text = result.recognizedWords;
        });
      },
      listenOptions: SpeechListenOptions(partialResults: true),
    );
    if (mounted) {
      setState(() {
        _isListening = true;
        _speechStatus = 'listening';
      });
    }
  }

  Future<void> _toggleListening() async {
    if (_isListening) {
      await _speech.stop();
      if (mounted) {
        setState(() {
          _isListening = false;
          _speechStatus = 'notListening';
        });
      }
    } else {
      await _startListening();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _waveController.dispose();
    _speech.stop();
    _transcriptController.dispose();
    super.dispose();
  }

  String get _formattedTime {
    final mins = (_secondsElapsed ~/ 60).toString().padLeft(2, '0');
    final secs = (_secondsElapsed % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  String get _currentQuestion =>
      _questions[_currentIndex % _questions.length];

  Future<void> _saveCurrentAndAdvance({required bool skip}) async {
    await _speech.stop();
    _recordedAnswers.add(
      RecordedAnswer(
        question: _currentQuestion,
        transcript: skip ? '' : _transcriptController.text.trim(),
        skipped: skip,
      ),
    );
    _transcriptController.clear();

    if (_currentIndex + 1 < widget.totalQuestions) {
      setState(() {
        _currentIndex++;
        _isListening = false;
        _speechStatus = _speechAvailable ? 'ready' : _speechStatus;
      });
      await _startListening();
    } else {
      _goToSummary();
    }
  }

  Future<void> _endEarly() async {
    await _speech.stop();
    final currentText = _transcriptController.text.trim();
    if (_recordedAnswers.length <= _currentIndex) {
      _recordedAnswers.add(
        RecordedAnswer(
          question: _currentQuestion,
          transcript: currentText,
          skipped: currentText.isEmpty,
        ),
      );
    }
    _goToSummary();
  }

  void _goToSummary() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => FeedbackSummaryScreen(
          roleTitle: widget.roleTitle,
          difficulty: widget.difficulty,
          answers: List<RecordedAnswer>.from(_recordedAnswers),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _currentIndex + 1 >= widget.totalQuestions;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageMargin,
            vertical: AppSpacing.gutterXl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'VOICE MOCK · ${widget.roleTitle.toUpperCase()}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.monoSm(color: AppColors.violet),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Text(
                    _formattedTime,
                    style: AppTypography.monoSm(color: AppColors.text),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              Text(
                'Question ${_currentIndex + 1} of ${widget.totalQuestions}',
                style: AppTypography.labelSm(color: AppColors.muted),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Container(
                padding: const EdgeInsets.all(AppSpacing.gutterLg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  _currentQuestion,
                  style: AppTypography.headlineMd(),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.gutterLg),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'LIVE TRANSCRIPT',
                            style: AppTypography.monoSm(color: AppColors.muted),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              _speechStatus.toUpperCase(),
                              textAlign: TextAlign.end,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.monoSm(
                                color: _speechStatus.startsWith('error') ||
                                        _speechStatus == 'Paused (timeout)'
                                    ? AppColors.error
                                    : AppColors.lime,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterSm),
                      Expanded(
                        child: TextField(
                          controller: _transcriptController,
                          maxLines: null,
                          expands: true,
                          style: AppTypography.bodyMd(),
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            hintText: _isListening
                                ? 'Listening... or type your answer here.'
                                : 'Mic paused. Tap mic to resume or type here.',
                            hintStyle:
                                AppTypography.bodyMd(color: AppColors.muted),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterXl),
              AnimatedBuilder(
                animation: _waveController,
                builder: (context, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(7, (i) {
                      final factor = _isListening
                          ? (0.4 + 0.6 * ((_waveController.value + i * 0.15) % 1))
                          : 0.25;
                      return Container(
                        width: 5,
                        height: 36 * factor,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        decoration: BoxDecoration(
                          color: i.isEven ? AppColors.violet : AppColors.lime,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusFull),
                        ),
                      );
                    }),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.gutterLg),
              Center(
                child: GestureDetector(
                  onTap: _toggleListening,
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(
                      color: AppColors.violet,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      _isListening ? Icons.mic : Icons.mic_off,
                      color: AppColors.onViolet,
                      size: 26,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.gutterXl),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _saveCurrentAndAdvance(skip: true),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.text,
                        side: const BorderSide(color: AppColors.border),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: const StadiumBorder(),
                      ),
                      child: Text('Skip', style: AppTypography.labelSm()),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: () => _saveCurrentAndAdvance(skip: false),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lime,
                        foregroundColor: AppColors.onLime,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: const StadiumBorder(),
                      ),
                      child: Text(
                        isLast ? 'Finish' : 'Next',
                        style: AppTypography.labelLg(color: AppColors.onLime),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterSm),
                  TextButton(
                    onPressed: _endEarly,
                    child: Text(
                      'End',
                      style: AppTypography.labelSm(color: AppColors.muted),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
