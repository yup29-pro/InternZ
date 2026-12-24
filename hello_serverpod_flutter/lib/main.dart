import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'firebase_options.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_setup_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const InternZApp());
}

class InternZApp extends StatelessWidget {
  const InternZApp({super.key});

  // TODO: Persist onboardingSeen in SharedPreferences.
  static const bool _onboardingSeen = false;

  static Future<Widget> _resolveStartScreen() async {
    await initializeClient();

    if (!client.authSessionManager.isAuthenticated) {
      if (!_onboardingSeen) {
        return OnboardingScreen(
          onComplete: (onboardingContext) {
            Navigator.of(onboardingContext).pushReplacement(
              MaterialPageRoute<void>(
                builder: (_) => _buildSignUpRoute(),
              ),
            );
          },
        );
      }
      return _buildLogInRoute();
    }

    try {
      final profile = await client.profile.getProfile();
      if (profile == null || !profile.profileComplete) {
        return _buildProfileSetupRoute(initialName: profile?.name ?? '');
      }
      return const MainShell();
    } catch (_) {
      return _buildLogInRoute();
    }
  }

  static Widget _buildSignUpRoute() {
    return SignUpScreen(
      onSuccess: (activeContext, name) {
        Navigator.of(activeContext).pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => _buildProfileSetupRoute(initialName: name),
          ),
        );
      },
    );
  }

  static Widget _buildLogInRoute() {
    return LogInScreen(
      onSuccess: (activeContext) async {
        try {
          final profile = await client.profile.getProfile();
          if (!activeContext.mounted) return;
          final next = (profile != null && profile.profileComplete)
              ? const MainShell()
              : _buildProfileSetupRoute(initialName: profile?.name ?? '');
          Navigator.of(activeContext).pushReplacement(
            MaterialPageRoute<void>(builder: (_) => next),
          );
        } catch (_) {
          if (!activeContext.mounted) return;
          Navigator.of(activeContext).pushReplacement(
            MaterialPageRoute<void>(
              builder: (_) => _buildProfileSetupRoute(),
            ),
          );
        }
      },
      onSignUpTap: (loginContext) {
        Navigator.of(loginContext).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => _buildSignUpRoute()),
        );
      },
    );
  }

  static Widget _buildProfileSetupRoute({String initialName = ''}) {
    return ProfileSetupScreen(
      initialName: initialName,
      onComplete: (setupContext) {
        Navigator.of(setupContext).pushReplacement(
          MaterialPageRoute<void>(builder: (_) => const MainShell()),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InternZ!',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        if (mq.size.width <= 480) {
          return child!;
        }
        const frameWidth = 430.0;
        const frameHeight = 900.0;
        return Container(
          color: const Color(0xFF050507),
          alignment: Alignment.center,
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: frameWidth,
              maxHeight: frameHeight,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(36),
              border: Border.all(
                color: const Color(0xFF22222A),
                width: 1.5,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x66000000),
                  blurRadius: 32,
                  offset: Offset(0, 16),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(36),
              child: MediaQuery(
                data: mq.copyWith(
                  size: const Size(frameWidth, frameHeight),
                ),
                child: child!,
              ),
            ),
          ),
        );
      },
      home: const SplashScreen(
        resolveNextScreen: _resolveStartScreen,
      ),
    );
  }
}
