import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';
import '../theme/app_theme.dart';

/// First-time Profile Setup screen matching Stitch's "7. Profile Setup".
class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({
    super.key,
    this.initialName = '',
    required this.onComplete,
  });

  final String initialName;
  final ValueChanged<BuildContext> onComplete;

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  static const List<String> _defaultSkills = [
    'Flutter',
    'Python',
    'React',
    'ML',
    'Cybersecurity',
    'Node',
    'SQL',
    'Figma',
  ];

  static const List<String> _targetRoles = [
    'Frontend',
    'AI/ML',
    'Security',
    'Full Stack',
    'Design',
  ];

  final List<String> _availableSkills = List<String>.from(_defaultSkills);
  final Set<String> _selectedSkills = {'Flutter', 'React'};
  final Set<String> _selectedRoles = {'Frontend'};
  final Set<String> _projectTech = {'Flutter'};

  final _projectTitleController = TextEditingController();
  final _projectLinkController = TextEditingController();
  final _projectDescController = TextEditingController();
  bool _isSaving = false;

  @override
  void dispose() {
    _projectTitleController.dispose();
    _projectLinkController.dispose();
    _projectDescController.dispose();
    super.dispose();
  }

  Future<void> _saveAndContinue() async {
    if (!_canContinue || _isSaving) return;
    setState(() => _isSaving = true);

    try {
      final projects = [
        {
          'title': _projectTitleController.text.trim(),
          'link': _projectLinkController.text.trim(),
          'description': _projectDescController.text.trim(),
          'tech': _projectTech.toList(),
        },
      ];
      final profile = UserProfile(
        userInfoId: 0,
        name: widget.initialName.isEmpty ? 'InternZ User' : widget.initialName,
        skills: _selectedSkills.toList(),
        targetRoles: _selectedRoles.toList(),
        projectsJson: jsonEncode(projects),
        linksJson: jsonEncode(<String, String>{}),
        profileComplete: true,
      );
      await client.profile
          .saveProfile(profile)
          .timeout(const Duration(seconds: 15));
      if (!mounted) return;
      widget.onComplete(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not save profile: $e',
            style: AppTypography.bodyMd(color: AppColors.text),
          ),
          backgroundColor: AppColors.surfaceContainerHigh,
        ),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  bool get _hasEnoughSkills => _selectedSkills.length >= 3;
  bool get _hasTargetRole => _selectedRoles.isNotEmpty;
  bool get _hasProject =>
      _projectTitleController.text.trim().isNotEmpty &&
      _projectDescController.text.trim().isNotEmpty;

  int get _completedParts =>
      (_hasEnoughSkills ? 1 : 0) +
      (_hasTargetRole ? 1 : 0) +
      (_hasProject ? 1 : 0);

  bool get _canContinue => _completedParts == 3;

  Future<void> _showAddCustomSkillDialog() async {
    final controller = TextEditingController();
    final added = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppColors.border),
        ),
        title: Text('Add custom skill', style: AppTypography.titleMd()),
        content: TextField(
          controller: controller,
          autofocus: true,
          style: AppTypography.bodyMd(),
          decoration: _inputDecoration('e.g. Docker, Rust, TensorFlow'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(
              'Cancel',
              style: AppTypography.labelLg(color: AppColors.muted),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                Navigator.of(dialogContext).pop(value);
              }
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
        if (!_availableSkills.contains(added)) {
          _availableSkills.add(added);
        }
        _selectedSkills.add(added);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: AppColors.lime,
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusSm),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'IZ',
                                style: AppTypography.monoMd(
                                  color: AppColors.onLime,
                                ).copyWith(fontSize: 15),
                              ),
                            ),
                            const SizedBox(width: AppSpacing.gutterSm),
                            Text(
                              'InternZ!',
                              style: AppTypography.titleMd()
                                  .copyWith(fontSize: 19.5),
                            ),
                          ],
                        ),
                        Text(
                          '$_completedParts/3 READY',
                          style: AppTypography.monoSm(
                            color: _canContinue
                                ? AppColors.lime
                                : AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    Container(
                      width: double.infinity,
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
                            'Set up your profile to get matched.',
                            style: AppTypography.headlineMd(),
                          ),
                          const SizedBox(height: AppSpacing.gutterSm),
                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusFull),
                            child: LinearProgressIndicator(
                              value: _completedParts / 3,
                              minHeight: 6,
                              backgroundColor: AppColors.surfaceContainer,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                AppColors.lime,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    _SectionHeader(
                      title: '1. Skills (pick at least 3)',
                      done: _hasEnoughSkills,
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    Wrap(
                      spacing: AppSpacing.gutterSm,
                      runSpacing: AppSpacing.gutterSm,
                      children: [
                        ..._availableSkills.map((skill) {
                          final selected = _selectedSkills.contains(skill);
                          return _SelectableChip(
                            label: skill,
                            selected: selected,
                            onTap: () {
                              setState(() {
                                if (selected) {
                                  _selectedSkills.remove(skill);
                                } else {
                                  _selectedSkills.add(skill);
                                }
                              });
                            },
                          );
                        }),
                        ActionChip(
                          onPressed: _showAddCustomSkillDialog,
                          backgroundColor: AppColors.surfaceContainer,
                          side: const BorderSide(color: AppColors.border),
                          shape: const StadiumBorder(),
                          label: Text(
                            '+ Add custom skill',
                            style: AppTypography.labelSm(color: AppColors.lime),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    _SectionHeader(
                      title: '2. Target roles',
                      done: _hasTargetRole,
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
                    Wrap(
                      spacing: AppSpacing.gutterSm,
                      runSpacing: AppSpacing.gutterSm,
                      children: _targetRoles.map((role) {
                        final selected = _selectedRoles.contains(role);
                        return _SelectableChip(
                          label: role,
                          selected: selected,
                          onTap: () {
                            setState(() {
                              if (selected) {
                                _selectedRoles.remove(role);
                              } else {
                                _selectedRoles.add(role);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppSpacing.gutterXl),
                    _SectionHeader(
                      title: '3. Add 1+ Project',
                      done: _hasProject,
                    ),
                    const SizedBox(height: AppSpacing.gutterSm),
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
                          TextField(
                            controller: _projectTitleController,
                            onChanged: (_) => setState(() {}),
                            style: AppTypography.bodyMd(),
                            decoration:
                                _inputDecoration('Project title (e.g. InternZ!)'),
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          TextField(
                            controller: _projectLinkController,
                            style: AppTypography.bodyMd(),
                            decoration: _inputDecoration(
                              'GitHub or demo link (optional)',
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          TextField(
                            controller: _projectDescController,
                            onChanged: (_) => setState(() {}),
                            style: AppTypography.bodyMd(),
                            decoration: _inputDecoration(
                              'One-line description of what you built',
                            ),
                          ),
                          const SizedBox(height: AppSpacing.gutterMd),
                          Text(
                            'Tech stack',
                            style: AppTypography.labelSm(),
                          ),
                          const SizedBox(height: AppSpacing.gutterSm),
                          Wrap(
                            spacing: AppSpacing.gutterSm,
                            runSpacing: AppSpacing.gutterSm,
                            children: [
                              ..._availableSkills.take(6).map((tech) {
                                final selected = _projectTech.contains(tech);
                                return _SelectableChip(
                                  label: tech,
                                  selected: selected,
                                  onTap: () {
                                    setState(() {
                                      if (selected) {
                                        _projectTech.remove(tech);
                                      } else {
                                        _projectTech.add(tech);
                                      }
                                    });
                                  },
                                );
                              }),
                              ..._projectTech
                                  .where(
                                    (t) => !_availableSkills.take(6).contains(t),
                                  )
                                  .map(
                                    (tech) => _SelectableChip(
                                      label: tech,
                                      selected: true,
                                      onTap: () => setState(
                                        () => _projectTech.remove(tech),
                                      ),
                                    ),
                                  ),
                              ActionChip(
                                onPressed: () async {
                                  await _showAddCustomSkillDialog();
                                  if (_availableSkills.isNotEmpty) {
                                    setState(() {
                                      _projectTech.add(_availableSkills.last);
                                    });
                                  }
                                },
                                backgroundColor: AppColors.surfaceContainer,
                                side: const BorderSide(color: AppColors.border),
                                shape: const StadiumBorder(),
                                label: Text(
                                  '+ Add custom tech stack',
                                  style: AppTypography.labelSm(
                                    color: AppColors.lime,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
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
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (_canContinue && !_isSaving)
                      ? _saveAndContinue
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.lime,
                    disabledBackgroundColor: AppColors.surfaceContainerHigh,
                    foregroundColor: AppColors.onLime,
                    disabledForegroundColor: AppColors.onLime,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const StadiumBorder(),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.onLime,
                          ),
                        )
                      : Text(
                          'Continue',
                          style: AppTypography.labelLg(color: AppColors.onLime),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTypography.bodyMd(color: AppColors.muted),
      filled: true,
      fillColor: AppColors.background,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMd,
        vertical: AppSpacing.gutterMd,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.lime, width: 1.5),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.done});

  final String title;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTypography.titleMd()),
        Icon(
          done ? Icons.check_circle : Icons.radio_button_unchecked,
          size: 18,
          color: done ? AppColors.lime : AppColors.muted,
        ),
      ],
    );
  }
}

class _SelectableChip extends StatelessWidget {
  const _SelectableChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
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
          color: selected ? AppColors.lime : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
          border: Border.all(
            color: selected ? AppColors.lime : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: AppTypography.labelSm(
            color: selected ? AppColors.onLime : AppColors.text,
          ),
        ),
      ),
    );
  }
}
