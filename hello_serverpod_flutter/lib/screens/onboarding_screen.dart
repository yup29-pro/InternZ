import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// 3-slide onboarding flow matching Stitch's Onboarding 1-3 screens.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
  });

  final ValueChanged<BuildContext> onComplete;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
      );
    } else {
      widget.onComplete(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageMargin,
            vertical: AppSpacing.gutterXl,
          ),
          child: Column(
            children: [
              _TopBar(onSkip: () => widget.onComplete(context)),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() => _currentPage = index);
                  },
                  children: const [
                    _OnboardingSlide(
                      visual: _SkillsOverScoresCard(),
                      title: 'Skills over scores',
                      subtitle:
                          'No CGPA cutoffs. Your projects and skills get you noticed.',
                    ),
                    _OnboardingSlide(
                      visual: _MatchedFeedCard(),
                      title: 'Internships matched to you',
                      subtitle:
                          'Fresh listings from across the web, ranked by your skills.',
                    ),
                    _OnboardingSlide(
                      visual: _VoiceMockCard(),
                      title: "Practice like it's real",
                      subtitle:
                          'Voice mock interviews built from the exact role you want.',
                    ),
                  ],
                ),
              ),
              _BottomNav(
                currentPage: _currentPage,
                onNext: _nextPage,
                onDotTap: (index) {
                  _pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutCubic,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.lime,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                alignment: Alignment.center,
                child: Text(
                  'IZ',
                  style: AppTypography.monoMd(color: AppColors.onLime)
                      .copyWith(fontSize: 14),
                ),
              ),
              const SizedBox(width: AppSpacing.gutterSm),
              Text(
                'InternZ!',
                style: AppTypography.titleMd().copyWith(fontSize: 20),
              ),
            ],
          ),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.muted,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.gutterMd,
                vertical: AppSpacing.gutterSm,
              ),
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Skip',
              style: AppTypography.labelLg(color: AppColors.muted)
                  .copyWith(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.visual,
    required this.title,
    required this.subtitle,
  });

  final Widget visual;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Center(child: visual)),
        const SizedBox(height: AppSpacing.gutterLg),
        Text(
          title,
          style: AppTypography.displayLgMobile().copyWith(fontSize: 28),
        ),
        const SizedBox(height: AppSpacing.gutterSm),
        Text(
          subtitle,
          style: AppTypography.bodyLg(color: AppColors.muted)
              .copyWith(fontSize: 14),
        ),
      ],
    );
  }
}

class _SkillsOverScoresCard extends StatelessWidget {
  const _SkillsOverScoresCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gutterMd,
              vertical: AppSpacing.gutterSm,
            ),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.block,
                        size: 18,
                        color: AppColors.muted,
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Flexible(
                        child: Text(
                          'CGPA 8.5+ Cutoff',
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyMd(color: AppColors.muted)
                              .copyWith(decoration: TextDecoration.lineThrough),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Text(
                  'Ignored',
                  style: AppTypography.monoSm(color: AppColors.muted),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          Container(
            padding: const EdgeInsets.all(AppSpacing.gutterLg),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: AppColors.lime.withValues(alpha: 0.16),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.code,
                              size: 18,
                              color: AppColors.lime,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Shipped Projects',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.titleMd()
                                      .copyWith(fontSize: 15),
                                ),
                                Text(
                                  'Verified from GitHub & Figma',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.labelSm()
                                      .copyWith(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: const BoxDecoration(
                        color: AppColors.lime,
                        borderRadius: BorderRadius.all(
                          Radius.circular(AppSpacing.radiusFull),
                        ),
                      ),
                      child: Text(
                        '+42 pts',
                        style: AppTypography.monoSm(color: AppColors.onLime)
                            .copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                const Wrap(
                  spacing: AppSpacing.gutterSm,
                  runSpacing: AppSpacing.gutterSm,
                  children: [
                    _SkillChip(label: 'React', dotColor: AppColors.lime),
                    _SkillChip(label: 'TypeScript', dotColor: AppColors.violet),
                    _SkillChip(label: 'UI Systems', dotColor: AppColors.lime),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label, required this.dotColor});

  final String label;
  final Color dotColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd,
        vertical: AppSpacing.gutterXs,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.gutterXs),
          Text(
            label,
            style: AppTypography.labelSm(color: AppColors.text),
          ),
        ],
      ),
    );
  }
}

class _MatchedFeedCard extends StatelessWidget {
  const _MatchedFeedCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'LIVE FEED · RANKED FOR YOU',
                style: AppTypography.monoSm(color: AppColors.muted),
              ),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.lime,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          const _MatchRow(
            title: 'Product Design Intern',
            subtitle: 'Linear · Remote · 2h ago',
            match: '96%',
            badgeBg: AppColors.lime,
            badgeText: AppColors.onLime,
            containerColor: AppColors.surfaceContainer,
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          _MatchRow(
            title: 'Frontend Engineer Intern',
            subtitle: 'Vercel · Hybrid · 5h ago',
            match: '93%',
            badgeBg: AppColors.lime.withValues(alpha: 0.16),
            badgeText: AppColors.lime,
            containerColor: AppColors.surfaceContainer,
          ),
          const SizedBox(height: AppSpacing.gutterMd),
          const Opacity(
            opacity: 0.8,
            child: _MatchRow(
              title: 'AI Product Intern',
              subtitle: 'Perplexity · SF · 1d ago',
              match: '89%',
              badgeBg: AppColors.surfaceContainer,
              badgeText: AppColors.muted,
              containerColor: AppColors.background,
            ),
          ),
        ],
      ),
    );
  }
}

class _MatchRow extends StatelessWidget {
  const _MatchRow({
    required this.title,
    required this.subtitle,
    required this.match,
    required this.badgeBg,
    required this.badgeText,
    required this.containerColor,
  });

  final String title;
  final String subtitle;
  final String match;
  final Color badgeBg;
  final Color badgeText;
  final Color containerColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.titleMd()),
                const SizedBox(height: AppSpacing.gutterXs),
                Text(subtitle, style: AppTypography.labelSm()),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gutterSm,
              vertical: AppSpacing.gutterXs,
            ),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            child: Text(
              match,
              style: AppTypography.monoSm(color: badgeText)
                  .copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _VoiceMockCard extends StatelessWidget {
  const _VoiceMockCard();

  static const List<(double height, bool isLime)> _bars = [
    (12, false),
    (24, false),
    (36, true),
    (20, false),
    (32, true),
    (16, false),
    (28, true),
    (40, false),
    (20, true),
    (12, false),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.gutterLg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.gutterSm,
                  vertical: AppSpacing.gutterXs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.violet.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
                ),
                child: Text(
                  'Voice Mock · Frontend',
                  style: AppTypography.labelSm(color: AppColors.text),
                ),
              ),
              Text(
                '02:14',
                style: AppTypography.monoSm(color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Container(
            padding: const EdgeInsets.all(AppSpacing.gutterMd),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              '“Walk me through how you reduced bundle load time in your portfolio project.”',
              style: AppTypography.bodyMd(),
            ),
          ),
          const SizedBox(height: AppSpacing.gutterLg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppColors.violet,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mic,
                  color: AppColors.onViolet,
                  size: 20,
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: _bars
                      .map(
                        (bar) => Container(
                          width: 4,
                          height: bar.$1,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: BoxDecoration(
                            color: bar.$2 ? AppColors.lime : AppColors.violet,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusFull,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
              Text(
                'Live',
                style: AppTypography.monoSm(color: AppColors.lime)
                    .copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.currentPage,
    required this.onNext,
    required this.onDotTap,
  });

  final int currentPage;
  final VoidCallback onNext;
  final ValueChanged<int> onDotTap;

  @override
  Widget build(BuildContext context) {
    final isLast = currentPage == 2;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.gutterMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: List.generate(3, (index) {
              final active = index == currentPage;
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onDotTap(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: AppSpacing.gutterSm),
                    width: active ? 32 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? AppColors.lime : AppColors.border,
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusFull),
                    ),
                  ),
                ),
              );
            }),
          ),
          ElevatedButton(
            onPressed: onNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lime,
              foregroundColor: AppColors.onLime,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              shape: const StadiumBorder(),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isLast ? 'Get started' : 'Next',
                  style: AppTypography.labelLg(color: AppColors.onLime)
                      .copyWith(fontSize: 15),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                const Icon(Icons.arrow_forward, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
