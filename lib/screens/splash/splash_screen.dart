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
      (_) => Future.delayed(const Duration(milliseconds: 2200), () async {
      if (!mounted) return;
      // context.pushNamed(AppRoutes.loginScreen.name);
      // return;
      final authProvider = context.read<AuthProvider>();

      final step = await authProvider.getOnBoardingProgress();
      Logger.info(step.toString());
      //todo logic to check the access token is expire or not
      final token = LocalStorageService.instance.getAuthToken;
      if (token != null && token.isNotEmpty) {
        final response = await StoryApiService.instance.getAllStories();
        response.fold(
          (l) async {
            if (l.code == "401"
            // &&    l.errorMsg.toLowerCase().contains(AppConstants.unAuthorized)
            ) {
              final result = await AuthApiServices().refreshToken();

              result.fold(
                (l) async {
                  context.goNamed(AppRoutes.loginScreen.name);
                },
                (r) {
                  LocalStorageService.instance.saveAuthToken(
                    r["session"]["accessToken"],
                  );
                  LocalStorageService.instance.saveRefreshToken(
                    r["session"]["refreshToken"],
                  );
                  DioClient.instance.addToken(r["session"]["accessToken"]);
                  context.goNamed(AppRoutes.homeScreen.name);
                },
              );
            }
          },
          (r) {
            context.goNamed(AppRoutes.homeScreen.name);
          },
        );
        return;
      }
      if (!mounted) {
        return;
      }
      // context.goNamed(AppRoutes.loginScreen.name);

      if (step != null) {
        authProvider.decideFirstScreen(context: context, step: step);
        return;
      } else {
        context.goNamed(AppRoutes.loginScreen.name);
      }
    }),
    );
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
