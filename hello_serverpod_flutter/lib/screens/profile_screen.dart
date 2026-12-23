import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';
import 'package:image_picker/image_picker.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart'
    hide UserProfile;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'login_screen.dart';
import 'profile_setup_screen.dart';
import 'signup_screen.dart';

/// Editable Profile screen matching Stitch's "14. Profile" design.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String _avatarPrefKey = 'internz_avatar_path';

  UserProfile? _profile;
  UserStats? _stats;
  int _appliedCount = 0;
  String? _avatarPath;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedAvatar = prefs.getString(_avatarPrefKey);
      final results = await Future.wait([
        client.profile.getProfile(),
        client.profile.getStats(),
        client.jobs.getApplications(),
      ]);
      final apps = results[2] as List<Application>;
      final applied = apps
          .where((a) {
            final s = a.status.toLowerCase();
            return s == 'applied' || s == 'interview' || s == 'offer';
          })
          .length;

      if (!mounted) return;
      setState(() {
        _avatarPath = savedAvatar;
        _profile = results[0] as UserProfile?;
        _stats = results[1] as UserStats?;
        _appliedCount = applied;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _pickAvatar() async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        imageQuality: 85,
      );
      if (picked == null) return;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_avatarPrefKey, picked.path);
      if (!mounted) return;
      setState(() => _avatarPath = picked.path);
    } catch (_) {}
  }

  List<Map<String, dynamic>> get _projects {
    final raw = _profile?.projectsJson ?? '[]';
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.cast<Map<String, dynamic>>();
      }
    } catch (_) {}
    return [];
  }

  Future<void> _openEditProfileSheet() async {
    final current = _profile ??
        UserProfile(
          userInfoId: 0,
          name: '',
          skills: const [],
          targetRoles: const [],
          projectsJson: '[]',
          linksJson: '{}',
          profileComplete: false,
        );

    final nameCtrl = TextEditingController(text: current.name);
    final collegeCtrl = TextEditingController(text: current.college ?? '');
    final gradCtrl = TextEditingController(
      text: current.graduationYear?.toString() ?? '',
    );
    final skills = List<String>.from(current.skills);
    final roles = List<String>.from(current.targetRoles);
    final projects = _projects
        .map((p) => Map<String, dynamic>.from(p))
        .toList();
    final customSkillCtrl = TextEditingController();
    final customRoleCtrl = TextEditingController();

    final allRoles = <String>{
      'Frontend',
      'AI/ML',
      'Security',
      'Full Stack',
      'Design',
      ...roles,
    }.toList();

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (_, setSheetState) => Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.pageMargin,
            AppSpacing.gutterLg,
            AppSpacing.pageMargin,
            MediaQuery.of(sheetCtx).viewInsets.bottom + AppSpacing.gutterXl,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Edit Profile', style: AppTypography.headlineMd()),
                const SizedBox(height: AppSpacing.gutterMd),
                TextField(
                  controller: nameCtrl,
                  style: AppTypography.bodyMd(),
                  decoration: _sheetInput('Full name'),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                TextField(
                  controller: collegeCtrl,
                  style: AppTypography.bodyMd(),
                  decoration: _sheetInput('College'),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                TextField(
                  controller: gradCtrl,
                  keyboardType: TextInputType.number,
                  style: AppTypography.bodyMd(),
                  decoration: _sheetInput('Graduation year (e.g. 2027)'),
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text('Target roles', style: AppTypography.labelSm()),
                const SizedBox(height: AppSpacing.gutterXs),
                Wrap(
                  spacing: AppSpacing.gutterSm,
                  runSpacing: AppSpacing.gutterSm,
                  children: allRoles.map((r) {
                    final active = roles.contains(r);
                    return ChoiceChip(
                      label: Text(r),
                      selected: active,
                      selectedColor: AppColors.lime,
                      backgroundColor: AppColors.surfaceContainer,
                      labelStyle: AppTypography.labelSm(
                        color: active ? AppColors.onLime : AppColors.text,
                      ),
                      onSelected: (val) => setSheetState(() {
                        if (val) {
                          roles.add(r);
                        } else {
                          roles.remove(r);
                        }
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: customRoleCtrl,
                        style: AppTypography.bodyMd(),
                        decoration: _sheetInput('Add custom role'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    ElevatedButton(
                      onPressed: () {
                        final val = customRoleCtrl.text.trim();
                        if (val.isNotEmpty) {
                          setSheetState(() {
                            if (!allRoles.contains(val)) allRoles.add(val);
                            if (!roles.contains(val)) roles.add(val);
                            customRoleCtrl.clear();
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lime,
                        foregroundColor: AppColors.onLime,
                        elevation: 0,
                      ),
                      child: const Text('Add'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Text('Skills', style: AppTypography.labelSm()),
                const SizedBox(height: AppSpacing.gutterXs),
                Wrap(
                  spacing: AppSpacing.gutterSm,
                  runSpacing: AppSpacing.gutterSm,
                  children: skills
                      .map(
                        (s) => Chip(
                          label: Text(s, style: AppTypography.labelSm()),
                          backgroundColor: AppColors.surfaceContainer,
                          deleteIconColor: AppColors.muted,
                          onDeleted: () =>
                              setSheetState(() => skills.remove(s)),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: AppSpacing.gutterSm),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: customSkillCtrl,
                        style: AppTypography.bodyMd(),
                        decoration: _sheetInput('Add custom skill'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.gutterSm),
                    ElevatedButton(
                      onPressed: () {
                        final val = customSkillCtrl.text.trim();
                        if (val.isNotEmpty && !skills.contains(val)) {
                          setSheetState(() {
                            skills.add(val);
                            customSkillCtrl.clear();
                          });
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.lime,
                        foregroundColor: AppColors.onLime,
                        elevation: 0,
                      ),
                      child: const Text('Add'),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.gutterMd),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Projects', style: AppTypography.labelSm()),
                    TextButton.icon(
                      onPressed: () async {
                        final created = await _showProjectDialog();
                        if (created != null) {
                          setSheetState(() => projects.add(created));
                        }
                      },
                      icon: const Icon(
                        Icons.add,
                        size: 16,
                        color: AppColors.lime,
                      ),
                      label: Text(
                        'Add Project',
                        style: AppTypography.labelSm(color: AppColors.lime),
                      ),
                    ),
                  ],
                ),
                ...projects.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final p = entry.value;
                  return Container(
                    margin: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
                    padding: const EdgeInsets.all(AppSpacing.gutterSm),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (p['title'] as String?) ?? 'Project',
                                style: AppTypography.labelLg(),
                              ),
                              if ((p['description'] as String? ?? '').isNotEmpty)
                                Text(
                                  p['description'] as String,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.labelSm(
                                    color: AppColors.muted,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.edit_outlined,
                            size: 18,
                            color: AppColors.lime,
                          ),
                          onPressed: () async {
                            final updated = await _showProjectDialog(initial: p);
                            if (updated != null) {
                              setSheetState(() => projects[idx] = updated);
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            size: 18,
                            color: AppColors.error,
                          ),
                          onPressed: () =>
                              setSheetState(() => projects.removeAt(idx)),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: AppSpacing.gutterLg),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final updated = current.copyWith(
                        name: nameCtrl.text.trim(),
                        college: collegeCtrl.text.trim().isEmpty
                            ? null
                            : collegeCtrl.text.trim(),
                        graduationYear: int.tryParse(gradCtrl.text.trim()),
                        skills: skills,
                        targetRoles: roles,
                        projectsJson: jsonEncode(projects),
                      );
                      await client.profile.saveProfile(updated);
                      if (sheetCtx.mounted) Navigator.of(sheetCtx).pop(true);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.lime,
                      foregroundColor: AppColors.onLime,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Save changes',
                      style: AppTypography.labelLg(color: AppColors.onLime),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (saved == true) {
      await _loadProfile();
    }
  }

  Future<Map<String, dynamic>?> _showProjectDialog({
    Map<String, dynamic>? initial,
  }) {
    final titleCtrl = TextEditingController(
      text: (initial?['title'] as String?) ?? '',
    );
    final linkCtrl = TextEditingController(
      text: (initial?['link'] as String?) ?? '',
    );
    final descCtrl = TextEditingController(
      text: (initial?['description'] as String?) ?? '',
    );
    final techCtrl = TextEditingController(
      text: ((initial?['tech'] as List<dynamic>?) ?? []).join(', '),
    );

    return showDialog<Map<String, dynamic>>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppColors.border),
        ),
        title: Text(
          initial == null ? 'Add Project' : 'Edit Project',
          style: AppTypography.titleMd(),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                style: AppTypography.bodyMd(),
                decoration: _sheetInput('Project Name'),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              TextField(
                controller: linkCtrl,
                style: AppTypography.bodyMd(),
                decoration: _sheetInput('Project Link / URL (optional)'),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              TextField(
                controller: descCtrl,
                style: AppTypography.bodyMd(),
                decoration: _sheetInput('Description'),
              ),
              const SizedBox(height: AppSpacing.gutterSm),
              TextField(
                controller: techCtrl,
                style: AppTypography.bodyMd(),
                decoration: _sheetInput('Tech Stack (e.g. Flutter, Serverpod)'),
              ),
            ],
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
              final title = titleCtrl.text.trim();
              if (title.isEmpty) return;
              final tech = techCtrl.text
                  .split(',')
                  .map((e) => e.trim())
                  .where((e) => e.isNotEmpty)
                  .toList();
              Navigator.of(dialogCtx).pop({
                'title': title,
                'link': linkCtrl.text.trim(),
                'description': descCtrl.text.trim(),
                'tech': tech,
              });
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lime,
              foregroundColor: AppColors.onLime,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Save',
              style: AppTypography.labelLg(color: AppColors.onLime),
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _sheetInput(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTypography.bodyMd(color: AppColors.muted),
      filled: true,
      fillColor: AppColors.background,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd,
        vertical: AppSpacing.gutterSm,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.lime),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final name = (_profile?.name.trim().isNotEmpty ?? false)
        ? _profile!.name.trim()
        : 'InternZ Builder';
    final initials = name
        .split(' ')
        .where((p) => p.isNotEmpty)
        .take(2)
        .map((p) => p[0].toUpperCase())
        .join();
    final college = _profile?.college ?? 'Add your college';
    final grad = _profile?.graduationYear != null
        ? ' · Class of ${_profile!.graduationYear}'
        : '';
    final skills = _profile?.skills ?? [];
    final targetRoles = _profile?.targetRoles ?? [];
    final projects = _projects;

    final streak = _stats?.streak ?? 0;
    final xp = _stats?.xp ?? 0;
    final mocks = _stats?.interviewsDone ?? 0;

    final badges = [
      (
        title: 'First Mock',
        unlocked: mocks >= 1,
        progress: '${mocks.clamp(0, 1)}/1 mock',
      ),
      (
        title: 'First Applied',
        unlocked: _appliedCount >= 1,
        progress: '${_appliedCount.clamp(0, 1)}/1 applied',
      ),
      (
        title: 'Streak Starter',
        unlocked: streak >= 3,
        progress: '${streak.clamp(0, 3)}/3 days',
      ),
      (
        title: 'XP Builder',
        unlocked: xp >= 100,
        progress: '${xp.clamp(0, 100)}/100 XP',
      ),
    ];

    final hasAvatar =
        _avatarPath != null && File(_avatarPath!).existsSync();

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
                  Row(
                    children: [
                      GestureDetector(
                        onTap: _pickAvatar,
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.lime,
                          backgroundImage: hasAvatar
                              ? FileImage(File(_avatarPath!))
                              : null,
                          child: hasAvatar
                              ? null
                              : Text(
                                  initials.isEmpty ? 'IZ' : initials,
                                  style: AppTypography.titleMd(
                                    color: AppColors.onLime,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, style: AppTypography.headlineMd()),
                            Text(
                              '$college$grad',
                              style:
                                  AppTypography.bodyMd(color: AppColors.muted),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: _openEditProfileSheet,
                        icon: const Icon(
                          Icons.edit_outlined,
                          color: AppColors.lime,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Row(
                    children: [
                      Expanded(
                        child: _StatTile(
                          label: 'Streak',
                          value: '${streak}d',
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        child: _StatTile(
                          label: 'XP',
                          value: '$xp',
                        ),
                      ),
                      const SizedBox(width: AppSpacing.gutterSm),
                      Expanded(
                        child: _StatTile(
                          label: 'Mocks',
                          value: '$mocks',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text('Target Roles', style: AppTypography.titleMd()),
                  const SizedBox(height: AppSpacing.gutterMd),
                  if (targetRoles.isEmpty)
                    Text(
                      'Tap edit to add target roles.',
                      style: AppTypography.bodyMd(color: AppColors.muted),
                    )
                  else
                    Wrap(
                      spacing: AppSpacing.gutterSm,
                      runSpacing: AppSpacing.gutterSm,
                      children: targetRoles
                          .map(
                            (r) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterMd,
                                vertical: AppSpacing.gutterSm,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Text(r, style: AppTypography.labelSm()),
                            ),
                          )
                          .toList(),
                    ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text('Skills', style: AppTypography.titleMd()),
                  const SizedBox(height: AppSpacing.gutterMd),
                  if (skills.isEmpty)
                    Text(
                      'Tap edit to add your skills.',
                      style: AppTypography.bodyMd(color: AppColors.muted),
                    )
                  else
                    Wrap(
                      spacing: AppSpacing.gutterSm,
                      runSpacing: AppSpacing.gutterSm,
                      children: skills
                          .map(
                            (s) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.gutterMd,
                                vertical: AppSpacing.gutterSm,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(
                                  AppSpacing.radiusFull,
                                ),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Text(s, style: AppTypography.labelSm()),
                            ),
                          )
                          .toList(),
                    ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text('Projects', style: AppTypography.titleMd()),
                  const SizedBox(height: AppSpacing.gutterMd),
                  if (projects.isEmpty)
                    Text(
                      'No projects added yet.',
                      style: AppTypography.bodyMd(color: AppColors.muted),
                    )
                  else
                    ...projects.map(
                      (p) => Container(
                        margin:
                            const EdgeInsets.only(bottom: AppSpacing.gutterSm),
                        padding: const EdgeInsets.all(AppSpacing.gutterLg),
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    (p['title'] as String?) ?? 'Project',
                                    style: AppTypography.titleMd(),
                                  ),
                                  const SizedBox(height: AppSpacing.gutterXs),
                                  Text(
                                    ((p['tech'] as List<dynamic>?) ?? [])
                                        .join(' · '),
                                    style: AppTypography.labelSm(
                                      color: AppColors.muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () async {
                                final rawLink =
                                    (p['link'] as String?)?.trim() ?? '';
                                if (rawLink.startsWith('http://') ||
                                    rawLink.startsWith('https://')) {
                                  await launchUrl(
                                    Uri.parse(rawLink),
                                    mode: LaunchMode.externalApplication,
                                  );
                                }
                              },
                              icon: const Icon(
                                Icons.open_in_new,
                                color: AppColors.lime,
                                size: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  Text('Badges', style: AppTypography.titleMd()),
                  const SizedBox(height: AppSpacing.gutterMd),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: AppSpacing.gutterSm,
                    crossAxisSpacing: AppSpacing.gutterSm,
                    childAspectRatio: 2.3,
                    children: badges.map((b) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.gutterMd,
                        ),
                        decoration: BoxDecoration(
                          color: b.unlocked
                              ? AppColors.violet.withValues(alpha: 0.16)
                              : AppColors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                          border: Border.all(
                            color: b.unlocked
                                ? AppColors.violet
                                : AppColors.border,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              b.unlocked
                                  ? Icons.workspace_premium
                                  : Icons.lock,
                              size: 18,
                              color: b.unlocked
                                  ? AppColors.violet
                                  : AppColors.muted,
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    b.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.labelSm(
                                      color: b.unlocked
                                          ? AppColors.text
                                          : AppColors.muted,
                                    ),
                                  ),
                                  if (!b.unlocked)
                                    Text(
                                      b.progress,
                                      style: AppTypography.monoSm(
                                        color: AppColors.muted,
                                      ).copyWith(fontSize: 10),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: AppSpacing.gutterXl),
                  _SettingsRow(
                    icon: Icons.logout,
                    label: 'Log out',
                    isDestructive: true,
                    onTap: () async {
                      await client.authSessionManager.signOutDevice();
                      if (!context.mounted) return;
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute<void>(
                          builder: (_) => LogInScreen(
                            onSuccess: (ctx) =>
                                Navigator.of(ctx).pushReplacement(
                              MaterialPageRoute<void>(
                                builder: (_) => const MainShell(),
                              ),
                            ),
                            onSignUpTap: (ctx) =>
                                Navigator.of(ctx).pushReplacement(
                              MaterialPageRoute<void>(
                                builder: (_) => SignUpScreen(
                                  onSuccess: (signUpCtx, name) =>
                                      Navigator.of(signUpCtx).pushReplacement(
                                    MaterialPageRoute<void>(
                                      builder: (_) => ProfileSetupScreen(
                                        initialName: name,
                                        onComplete: (setupCtx) =>
                                            Navigator.of(setupCtx)
                                                .pushReplacement(
                                          MaterialPageRoute<void>(
                                            builder: (_) => const MainShell(),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        (_) => false,
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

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
          Text(value, style: AppTypography.headlineMd(color: AppColors.lime)),
          const SizedBox(height: 2),
          Text(label, style: AppTypography.labelSm(color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? AppColors.error : AppColors.text;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.gutterSm),
        padding: const EdgeInsets.all(AppSpacing.gutterMd),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: AppSpacing.gutterMd),
            Expanded(
              child: Text(label, style: AppTypography.bodyMd(color: color)),
            ),
            const Icon(Icons.chevron_right, color: AppColors.muted, size: 20),
          ],
        ),
      ),
    );
  }
}
