import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'applications_screen.dart';
import 'feed_screen.dart';
import 'job_detail_screen.dart';
import 'profile_screen.dart';
import 'train_screen.dart';

/// Main 4-tab shell (Home | Feed | Train | Profile) hosting HomeScreen.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final GlobalKey<_HomeScreenState> _homeKey = GlobalKey<_HomeScreenState>();
  final GlobalKey<TrainScreenState> _trainKey = GlobalKey<TrainScreenState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          HomeScreen(
            key: _homeKey,
            onStartPractice: () => setState(() => _currentIndex = 2),
          ),
          const FeedScreen(),
          TrainScreen(key: _trainKey),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            splashFactory: NoSplash.splashFactory,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
            if (index == 0) {
              _homeKey.currentState?._loadDashboard();
            } else if (index == 2) {
              _trainKey.currentState?.reload();
            }
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.surface,
          selectedItemColor: AppColors.lime,
          unselectedItemColor: AppColors.muted,
          selectedLabelStyle: AppTypography.labelSm(color: AppColors.lime),
          unselectedLabelStyle: AppTypography.labelSm(color: AppColors.muted),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.work_outline),
              activeIcon: Icon(Icons.work),
              label: 'Feed',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.mic_none),
              activeIcon: Icon(Icons.mic),
              label: 'Train',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
      ),
    );
  }
}

/// Home Dashboard matching Stitch's "8. Home — InternZ! Dashboard".
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onStartPractice,
  });

  final VoidCallback onStartPractice;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserProfile? _profile;
  UserStats? _stats;
  List<Job> _topMatches = [];
  List<Application> _applications = [];

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    try {
      final results = await Future.wait([
        client.profile.getProfile(),
        client.profile.getStats(),
        client.jobs.getTopMatches(),
        client.jobs.getApplications(),
      ]);
      if (!mounted) return;
      setState(() {
        _profile = results[0] as UserProfile?;
        _stats = results[1] as UserStats?;
        _topMatches = results[2] as List<Job>;
        _applications = results[3] as List<Application>;
      });
    } catch (_) {
      // Keep graceful defaults if offline.
    }
  }

  int _countStatus(String status) => _applications
      .where((a) => a.status.toLowerCase() == status.toLowerCase())
      .length;

  void _openTrackerTab(int tabIndex) {
    Navigator.of(context)
        .push(
          MaterialPageRoute<void>(
            builder: (_) => ApplicationsScreen(initialTab: tabIndex),
          ),
        )
        .then((_) => _loadDashboard());
  }

  @override
  Widget build(BuildContext context) {
    final firstName = (_profile?.name.trim().isNotEmpty ?? false)
        ? _profile!.name.trim().split(' ').first
        : 'InternZ';
    final streak = _stats?.streak ?? 0;
    final xp = _stats?.xp ?? 0;
    final readiness = _stats?.readinessScore ?? 0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.pageMargin,
          vertical: AppSpacing.gutterXl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'InternZ!',
                      style: AppTypography.monoSm(color: AppColors.lime),
                    ),
                    const SizedBox(height: AppSpacing.gutterXs),
                    Text('Hey, $firstName', style: AppTypography.headlineLg()),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterSm,
                        vertical: AppSpacing.gutterXs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.violet.withValues(alpha: 0.16),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusFull),
                        border: Border.all(
                          color: AppColors.violet.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.local_fire_department,
                            size: 16,
                            color: AppColors.violet,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${streak}d',
                            style: AppTypography.monoSm(color: AppColors.text),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.gutterSm,
                        vertical: AppSpacing.gutterXs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusFull),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        '$xp XP',
                        style: AppTypography.monoSm(color: AppColors.lime),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            Container(
              padding: const EdgeInsets.all(AppSpacing.gutterLg),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                border: Border.all(color: AppColors.border),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: CustomPaint(
                      painter: _ReadinessRingPainter(
                        progress: (readiness.clamp(0, 100)) / 100,
                      ),
                      child: Center(
                        child: Text(
                          '$readiness%',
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Readiness Score',
                          style: AppTypography.titleMd(),
                        ),
                        const SizedBox(height: AppSpacing.gutterXs),
                        Text(
                          readiness == 0
                              ? 'Complete 1 voice mock to boost your score.'
                              : 'Keep practicing voice mocks to push toward 90%+.',
                          style: AppTypography.bodyMd(color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            Text('Top matches today', style: AppTypography.titleMd()),
            const SizedBox(height: AppSpacing.gutterMd),
            SizedBox(
              height: 132,
              child: _topMatches.isEmpty
                  ? Center(
                      child: Text(
                        'No matches yet. Check back soon!',
                        style: AppTypography.bodyMd(color: AppColors.muted),
                      ),
                    )
                  : ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _topMatches.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(width: AppSpacing.gutterMd),
                      itemBuilder: (context, index) {
                        final job = _topMatches[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => JobDetailScreen(
                                  job: JobListing(
                                    id: '${job.id ?? index}',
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
                                  ),
                                  isSaved: false,
                                  onToggleSave: () {},
                                ),
                              ),
                            );
                          },
                          child: Container(
                            width: 236,
                            padding: const EdgeInsets.all(AppSpacing.gutterLg),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        job.company,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTypography.labelSm(
                                          color: AppColors.muted,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.gutterXs),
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
                                        '92%',
                                        style: AppTypography.monoSm(
                                          color: AppColors.onLime,
                                        ).copyWith(fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  job.role,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.titleMd(),
                                ),
                                Text(
                                  '${job.workMode} · ${job.postedAgo}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.labelSm(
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
            const SizedBox(height: AppSpacing.gutterXl),
            GestureDetector(
              onTap: widget.onStartPractice,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.gutterLg),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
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
                    const SizedBox(width: AppSpacing.gutterMd),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Continue practice',
                            style: AppTypography.titleMd(),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Voice mock · Frontend Engineer',
                            style: AppTypography.bodyMd(color: AppColors.muted),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      color: AppColors.lime,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            Text('Application tracker', style: AppTypography.titleMd()),
            const SizedBox(height: AppSpacing.gutterMd),
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openTrackerTab(0),
                    child: _TrackerTile(
                      label: 'Saved',
                      count: '${_countStatus('saved')}',
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openTrackerTab(1),
                    child: _TrackerTile(
                      label: 'Applied',
                      count: '${_countStatus('applied')}',
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openTrackerTab(2),
                    child: _TrackerTile(
                      label: 'Interview',
                      count: '${_countStatus('interview')}',
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.gutterSm),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _openTrackerTab(3),
                    child: _TrackerTile(
                      label: 'Offer',
                      count: '${_countStatus('offer')}',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackerTile extends StatelessWidget {
  const _TrackerTile({required this.label, required this.count});

  final String label;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.gutterMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text(count, style: AppTypography.headlineMd(color: AppColors.lime)),
          const SizedBox(height: 2),
          Text(label, style: AppTypography.labelSm(color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _ReadinessRingPainter extends CustomPainter {
  const _ReadinessRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 6.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final trackPaint = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final activePaint = Paint()
      ..color = AppColors.lime
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(_ReadinessRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
