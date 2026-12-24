import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../theme/app_theme.dart';

/// Log In screen matching Stitch's "6. Log In — Welcome Back" design.
class LogInScreen extends StatefulWidget {
  const LogInScreen({
    super.key,
    required this.onSuccess,
    required this.onSignUpTap,
  });

  final ValueChanged<BuildContext> onSuccess;
  final ValueChanged<BuildContext> onSignUpTap;

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false) || _isLoading) return;
    setState(() => _isLoading = true);

    try {
      final credential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      final idToken = await credential.user?.getIdToken();
      if (idToken == null || idToken.isEmpty) {
        throw Exception('Could not retrieve Firebase ID token.');
      }

      final authSuccess = await client.firebaseIdp.login(idToken: idToken);
      await client.authSessionManager.updateSignedInUser(authSuccess);

      if (!mounted) return;
      widget.onSuccess(context);
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      final message = switch (e.code) {
        'user-not-found' ||
        'wrong-password' ||
        'invalid-credential' =>
          'Invalid email or password.',
        'invalid-email' => 'Please enter a valid email address.',
        _ => e.message ?? 'Log in failed.',
      };
      _showStubMessage(message);
    } catch (e) {
      if (!mounted) return;
      _showStubMessage('Log in failed: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showStubMessage(String message) {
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
                        'LOG IN',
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
                        'Welcome back',
                        style: AppTypography.headlineLg(),
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      Text(
                        'Pick up your matches and voice practice.',
                        style: AppTypography.bodyMd(color: AppColors.muted),
                      ),
                      const SizedBox(height: AppSpacing.gutterXl),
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Password',
                            style: AppTypography.labelSm(color: AppColors.text),
                          ),
                          GestureDetector(
                            onTap: () =>
                                _showStubMessage('Password reset coming soon'),
                            child: Text(
                              'Forgot password?',
                              style: AppTypography.labelSm(
                                color: AppColors.muted,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.gutterXs),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _submit(),
                        style: AppTypography.bodyMd(),
                        decoration: _inputDecoration(
                          hint: 'Enter your password',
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
                                    'Log in',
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
                        onPressed: () =>
                            _showStubMessage('Google sign-in coming soon'),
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
                      'New here?',
                      style: AppTypography.bodyMd(color: AppColors.muted),
                    ),
                    TextButton(
                      onPressed: () => widget.onSignUpTap(context),
                      child: Text(
                        'Sign up',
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
