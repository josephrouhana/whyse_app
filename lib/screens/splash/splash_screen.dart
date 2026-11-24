import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:redstreakapp/core/utils/shared_pref.dart';
import 'package:redstreakapp/screens/auth/widgets/aurora_sky.dart';
import 'package:redstreakapp/screens/auth/widgets/whyse_brand_mark.dart';
import 'package:redstreakapp/core/helper/log_helper.dart';
import 'package:redstreakapp/providers/auth/auth_provider.dart';
import 'package:redstreakapp/core/routes/user_routes.dart';
import 'package:redstreakapp/core/network/base_api_service.dart';
import 'package:redstreakapp/services/home/story_api_service.dart';

import '../../services/auth/auth_api_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Go to next screen after delay
    // Start timing once the splash is actually on screen, so its whole
    // animation (about 1.7 s) plays before we move on.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) =>
          Future.delayed(const Duration(milliseconds: 2200), _routeFromSplash),
    );
  }

  /// Longest we wait on the network before giving up and showing login.
  static const _requestTimeout = Duration(seconds: 15);

  /// Picks the first screen. Whatever goes wrong (no token, an unexpected
  /// API error, a timeout, an unknown onboarding step), the user ends up on
  /// the login screen instead of being stuck on the splash.
  Future<void> _routeFromSplash() async {
    if (!mounted) return;
    try {
      final destination = await _decideDestination();
      if (!mounted) return;
      if (destination == null) return; // decideFirstScreen already navigated
      context.goNamed(destination);
    } catch (e) {
      Logger.info("Splash routing failed, showing login: $e");
      if (!mounted) return;
      context.goNamed(AppRoutes.loginScreen.name);
    }
  }

  /// Returns the route name to open, or null when navigation already happened.
  Future<String?> _decideDestination() async {
    final authProvider = context.read<AuthProvider>();

    final step = await authProvider.getOnBoardingProgress().timeout(
      _requestTimeout,
    );
    Logger.info(step.toString());

    final token = LocalStorageService.instance.getAuthToken;
    if (token != null && token.isNotEmpty) {
      final response = await StoryApiService.instance.getAllStories().timeout(
        _requestTimeout,
      );
      final isUnauthorized = response.fold(
        (l) => l.code == "401",
        (_) => false,
      );
      final succeeded = response.fold((_) => false, (_) => true);

      if (succeeded) return AppRoutes.homeScreen.name;
      if (!isUnauthorized) {
        // Server or network error: don't hang, let the user sign in again.
        return AppRoutes.loginScreen.name;
      }

      final refresh = await AuthApiServices().refreshToken().timeout(
        _requestTimeout,
      );
      final session = refresh.fold((_) => null, (r) => r["session"]);
      final accessToken = session?["accessToken"];
      final refreshToken = session?["refreshToken"];
      if (accessToken is! String || accessToken.isEmpty) {
        return AppRoutes.loginScreen.name;
      }
      await LocalStorageService.instance.saveAuthToken(accessToken);
      if (refreshToken is String && refreshToken.isNotEmpty) {
        await LocalStorageService.instance.saveRefreshToken(refreshToken);
      }
      DioClient.instance.addToken(accessToken);
      return AppRoutes.homeScreen.name;
    }

    if (step == null || !mounted) return AppRoutes.loginScreen.name;
    final navigated = authProvider.decideFirstScreen(
      context: context,
      step: step,
    );
    return navigated ? null : AppRoutes.loginScreen.name;
  }

  @override
  Widget build(BuildContext context) {
    // Same night sky as login; the brand mark animates in here, then glides
    // up into the login screen (shared Hero) when we navigate.
    return const Scaffold(
      backgroundColor: WhyseNight.sky,
      body: Stack(
        fit: StackFit.expand,
        children: [
          AuroraSky(),
          SafeArea(child: Center(child: WhyseBrandMark(animateIn: true))),
        ],
      ),
    );
  }
}
