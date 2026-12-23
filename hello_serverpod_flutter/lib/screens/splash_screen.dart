import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Seamless circular splash screen continuing from the Android native icon.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.resolveNextScreen,
  });

  final Future<Widget> Function() resolveNextScreen;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static const Duration _totalDuration = Duration(milliseconds: 2600);
  static const Duration _exitFadeDuration = Duration(milliseconds: 400);

  late final AnimationController _controller;
  late final AnimationController _pulseController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _ringProgress;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  late final Future<Widget> _nextScreenFuture;

  @override
  void initState() {
    super.initState();
    _nextScreenFuture = widget.resolveNextScreen();

    _controller = AnimationController(
      vsync: this,
      duration: _totalDuration,
    );

    // Continuously spins the arc and pulses the ambient glow while waiting
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();

    _logoScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.35, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
      ),
    );

    _ringProgress = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.85, curve: Curves.easeInOutCubic),
      ),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.65, curve: Curves.easeOut),
      ),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.2, 0.65, curve: Curves.easeOut),
      ),
    );

    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed && mounted) {
        final next = await _nextScreenFuture;
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          PageRouteBuilder<void>(
            transitionDuration: _exitFadeDuration,
            pageBuilder: (_, _, _) => next,
            transitionsBuilder: (_, animation, _, child) => FadeTransition(
              opacity: animation,
              child: child,
            ),
          ),
        );
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) _controller.forward();
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: AnimatedBuilder(
          animation: Listenable.merge([_controller, _pulseController]),
          builder: (context, _) {
            final spin = _pulseController.value;
            // Smooth 0 -> 1 -> 0 wave for the breathing glow
            final breathe = math.sin(spin * math.pi);

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 140,
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 116 + (breathe * 22),
                        height: 116 + (breathe * 22),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              AppColors.violet
                                  .withValues(alpha: 0.14 + (breathe * 0.14)),
                              AppColors.lime
                                  .withValues(alpha: 0.08 + (breathe * 0.08)),
                              AppColors.background.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                      CustomPaint(
                        size: const Size(118, 118),
                        painter: _CircularRingPainter(
                          progress: _ringProgress.value,
                          rotation: spin * 2 * math.pi,
                          trackColor: AppColors.border,
                          activeColor: AppColors.lime,
                          accentColor: AppColors.violet,
                          strokeWidth: 4.0,
                        ),
                      ),
                      FadeTransition(
                        opacity: _logoFade,
                        child: Transform.scale(
                          scale: _logoScale.value,
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/internz_app_icon.png',
                              width: 96,
                              height: 96,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXl),
                Opacity(
                  opacity: _textFade.value,
                  child: Transform.translate(
                    offset: _textSlide.value,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'InternZ!',
                          style: AppTypography.displayLgMobile(),
                        ),
                        const SizedBox(height: AppSpacing.gutterXs),
                        Text(
                          'Skills over scores.',
                          style: AppTypography.bodyLg(color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CircularRingPainter extends CustomPainter {
  const _CircularRingPainter({
    required this.progress,
    required this.rotation,
    required this.trackColor,
    required this.activeColor,
    required this.accentColor,
    required this.strokeWidth,
  });

  final double progress;
  final double rotation;
  final Color trackColor;
  final Color activeColor;
  final Color accentColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    // Keeps an unmistakable gap so rotation is clearly visible at all times
    final sweep = (1.55 * math.pi) * progress.clamp(0.18, 1.0);

    final activePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        startAngle: 0.0,
        endAngle: 2 * math.pi,
        colors: [
          accentColor.withValues(alpha: 0.25),
          activeColor,
          activeColor,
        ],
        stops: const [0.0, 0.55, 1.0],
        transform: GradientRotation(-math.pi / 2 + rotation),
      ).createShader(rect);

    canvas.drawArc(
      rect,
      -math.pi / 2 + rotation,
      sweep,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(_CircularRingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.rotation != rotation ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.activeColor != activeColor ||
      oldDelegate.accentColor != accentColor;
}
