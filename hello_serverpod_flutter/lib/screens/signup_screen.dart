import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

/// Sign Up screen matching Stitch's "5. Sign Up — Create Account" design.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({
    super.key,
    required this.onSuccess,
  });

  final void Function(BuildContext context, String name) onSuccess;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isLoading) return;
    setState(() => _isLoading = true);

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    try {
      if (client.authSessionManager.isAuthenticated) {
        await client.authSessionManager.signOutDevice();
      }
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await credential.user?.updateDisplayName(name);
      final idToken = await credential.user?.getIdToken();
      if (idToken == null || idToken.isEmpty) {
        throw Exception('Could not retrieve Firebase ID token.');
      }

      final authSuccess = await client.firebaseIdp.login(idToken: idToken);
      await client.authSessionManager.updateSignedInUser(authSuccess);

      if (!mounted) return;
      widget.onSuccess(context, name);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      final message = switch (e.code) {
        'email-already-in-use' => 'An account already exists for that email.',
        'weak-password' => 'Password is too weak (use at least 8 characters).',
        'invalid-email' => 'Please enter a valid email address.',
        _ => e.message ?? 'Sign up failed.',
      };
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: AppTypography.bodyMd(color: AppColors.text),
          ),
          backgroundColor: AppColors.surfaceContainerHigh,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Sign up failed: $e',
            style: AppTypography.bodyMd(color: AppColors.text),
          ),
          backgroundColor: AppColors.surfaceContainerHigh,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<String?> _promptVerificationCode(String email) {
    final codeController = TextEditingController();
    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          side: const BorderSide(color: AppColors.border),
        ),
        title: Text('Verify email', style: AppTypography.titleMd()),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter the 6-digit code logged on the server for $email.',
              style: AppTypography.bodyMd(color: AppColors.muted),
            ),
            const SizedBox(height: AppSpacing.gutterMd),
            TextField(
              controller: codeController,
              keyboardType: TextInputType.number,
              autofocus: true,
              style: AppTypography.monoMd(),
              decoration: _inputDecoration(hint: '123456'),
            ),
          ],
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
            onPressed: () =>
                Navigator.of(dialogContext).pop(codeController.text.trim()),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.lime,
              foregroundColor: AppColors.onLime,
              elevation: 0,
              shape: const StadiumBorder(),
            ),
            child: Text(
              'Verify',
              style: AppTypography.labelLg(color: AppColors.onLime),
            ),
          ),
        ],
      ),
    );
  }

  void _showComingSoon() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Google sign-in coming soon',
          style: AppTypography.bodyMd(color: AppColors.text),
        ),
        backgroundColor: AppColors.surfaceContainerHigh,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageMargin,
            vertical: AppSpacing.gutterXl,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.vertical -
                  (AppSpacing.gutterXl * 2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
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
                            style:
                                AppTypography.titleMd().copyWith(fontSize: 19.5),
                          ),
                        ],
                      ),
                      Text(
                        'SIGN UP',
                        style: AppTypography.monoSm(color: AppColors.muted),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXl),
                Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Create your account',
                        style: AppTypography.headlineLg(),
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      Text(
                        'Match with internships by what you can build.',
                        style: AppTypography.bodyMd(color: AppColors.muted),
                      ),
                      const SizedBox(height: AppSpacing.gutterXl),
                      Text(
                        'Full name',
                        style: AppTypography.labelSm(color: AppColors.text),
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      TextFormField(
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        style: AppTypography.bodyMd(),
                        decoration: _inputDecoration(hint: 'Maya Patel'),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.gutterLg),
                      Text(
                        'Email',
                        style: AppTypography.labelSm(color: AppColors.text),
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        style: AppTypography.bodyMd(),
                        decoration:
                            _inputDecoration(hint: 'maya@university.edu'),
                        validator: (value) {
                          final email = value?.trim() ?? '';
                          if (email.isEmpty ||
                              !email.contains('@') ||
                              !email.contains('.')) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.gutterLg),
                      Text(
                        'Password',
                        style: AppTypography.labelSm(color: AppColors.text),
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(),
                        style: AppTypography.bodyMd(),
                        decoration: _inputDecoration(
                          hint: 'At least 8 characters',
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.muted,
                              size: 20,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.length < 8) {
                            return 'Password must be at least 8 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: AppSpacing.gutterLg),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.lime,
                          foregroundColor: AppColors.onLime,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterXl,
                            vertical: AppSpacing.gutterMd,
                          ),
                          shape: const StadiumBorder(),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.onLime,
                                ),
                              )
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Create account',
                                    style: AppTypography.labelLg(
                                      color: AppColors.onLime,
                                    ),
                                  ),
                                  const SizedBox(width: AppSpacing.gutterSm),
                                  const Icon(Icons.arrow_forward, size: 18),
                                ],
                              ),
                      ),
                      const SizedBox(height: AppSpacing.gutterXl),
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(color: AppColors.border, height: 1),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.gutterMd,
                            ),
                            child: Text(
                              'or',
                              style: AppTypography.monoSm(
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                          const Expanded(
                            child: Divider(color: AppColors.border, height: 1),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterXl),
                      OutlinedButton(
                        onPressed: _showComingSoon,
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.surface,
                          foregroundColor: AppColors.text,
                          side: const BorderSide(color: AppColors.border),
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.gutterXl,
                            vertical: AppSpacing.gutterMd,
                          ),
                          shape: const StadiumBorder(),
                        ),
                        child: Text(
                          'Continue with Google',
                          style: AppTypography.labelLg(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.gutterXl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: AppTypography.bodyMd(color: AppColors.muted),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute<void>(
                            builder: (_) => LogInScreen(
                              onSuccess: (loginCtx) =>
                                  widget.onSuccess(loginCtx, ''),
                              onSignUpTap: (loginContext) {
                                Navigator.of(loginContext).pushReplacement(
                                  MaterialPageRoute<void>(
                                    builder: (_) => SignUpScreen(
                                      onSuccess: widget.onSuccess,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                      child: Text(
                        'Log in',
                        style: AppTypography.labelLg(color: AppColors.lime),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: AppTypography.bodyMd(color: AppColors.muted),
      filled: true,
      fillColor: AppColors.surface,
      suffixIcon: suffixIcon,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.lime, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        borderSide: const BorderSide(color: AppColors.error, width: 1.5),
      ),
    );
  }
}
