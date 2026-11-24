import 'dart:io';

import 'package:redstreakapp/core/constants/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:redstreakapp/core/constants/app_assets.dart';
import 'package:redstreakapp/core/constants/text_style.dart';
import 'package:redstreakapp/core/utils/custom_loader.dart';
import 'package:redstreakapp/core/widgets/custom_toast.dart';
import 'package:redstreakapp/core/utils/external_links.dart';
import 'package:redstreakapp/screens/auth/widgets/auth_chrome.dart';
import 'package:redstreakapp/screens/auth/widgets/aurora_sky.dart';
import 'package:redstreakapp/screens/auth/widgets/whyse_brand_mark.dart';
import 'package:redstreakapp/providers/auth/auth_provider.dart';
import 'package:redstreakapp/core/routes/user_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AuthProvider>().clearLoginFields();
      }
    });
    super.dispose();
  }

  /// Google or Apple: get the token from the phone's sign-in sheet, then log
  /// in, or start sign-up when no Whyse account exists yet.
  Future<void> _socialLogin(
    AuthProvider provider, {
    required bool apple,
  }) async {
    if (provider.isGoogleSignInInProgress ||
        provider.isAppleSignInInProgress ||
        provider.isSocialLoginLoading) {
      return;
    }
    final name = apple ? "Apple" : "Google";
    final idToken = apple
        ? await provider.getAppleIDTokenForLogin()
        : await provider.getGoogleIDTokenForLogin();
    if (!mounted) return;
    if (idToken == null) {
      AppToast.info(
        context: context,
        message: "You have cancelled $name Sign-In",
      );
      return;
    }
    await provider.beginSocialLogin(
      context: context,
      idToken: idToken,
      onAccountFound: () {
        if (!mounted) return;
        AppToast.success(context, "Login Successfully.");
        provider.navigateToHomeScreen(context);
      },
      onNoAccountFound: () async {
        if (!mounted) return;
        await provider.finalizeGoogleSignup(
          context: context,
          onProfileInfo: () {
            context.pushNamed(AppRoutes.profileInfoScreen.name);
            AppToast.success(
              context,
              "Please complete your on-boarding session",
            );
          },
          onParentEmail: () {
            context.pushNamed(AppRoutes.parentEmailScreen.name);
          },
          onFailed: (error) {
            if (!mounted) return;
            AppToast.error(context, error);
          },
        );
      },
      onFailed: (error) {
        if (!mounted) return;
        AppToast.error(context, "Failed $name login,\nPlease try again");
      },
    );
  }

  void _openEmailLogin(AuthProvider provider) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      builder: (_) => const _EmailLoginSheet(),
    );
  }

  void _openSignUp(AuthProvider provider) {
    provider.clearLoginFields();
    context.pushNamed(AppRoutes.signUpScreen.name);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      backgroundColor: WhyseNight.sky,
      body: Consumer<AuthProvider>(
        builder: (context, provider, child) => Stack(
          children: [
            const Positioned.fill(child: AuroraSky()),
            Column(
              children: [
                // Sky: wordmark and tagline.
                Expanded(
                  child: SafeArea(
                    bottom: false,
                    // Same Hero as the splash, so the mark glides up here.
                    child: const Center(child: WhyseBrandMark()),
                  ),
                ),
                // Bottom card: sign-in choices, sliding up from below.
                _RiseIn(
                  rise: 80,
                  delay: const Duration(milliseconds: 200),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.fromLTRB(36, 32, 36, bottomInset + 16),
                    color: AppColors.backgroundColor,
                    alignment: Alignment.topCenter,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 340),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Apple's own sign-in sheet exists only on iPhone/iPad.
                          if (Platform.isIOS) ...[
                            _BigButton(
                              label: 'Continue with Apple',
                              // Apple's style: black on light, white on dark.
                              background: AppColors.isDark
                                  ? Colors.white
                                  : Colors.black,
                              foreground: AppColors.isDark
                                  ? Colors.black
                                  : Colors.white,
                              icon: SvgIcon(
                                AppAssets.apple,
                                size: 20,
                                color: AppColors.isDark
                                    ? Colors.black
                                    : Colors.white,
                              ),
                              onTap: () => _socialLogin(provider, apple: true),
                            ),
                            12.verticalSpace,
                          ],
                          _BigButton(
                            label: 'Continue with Google',
                            background: AppColors.surface,
                            foreground: AuthChrome.body,
                            border: AppColors.divider,
                            icon: SvgIcon(AppAssets.google, size: 20.sp),
                            onTap: () => _socialLogin(provider, apple: false),
                          ),
                          14.h.verticalSpace,
                          _OrDivider(),
                          14.h.verticalSpace,
                          _BigButton(
                            label: 'Log in',
                            gradient: WhyseNight.action,
                            glow: true,
                            foreground: WhyseNight.sky,
                            icon: Icon(
                              Icons.mail_outline_rounded,
                              size: 20,
                              color: WhyseNight.sky,
                            ),
                            onTap: () => _openEmailLogin(provider),
                          ),
                          14.verticalSpace,
                          Center(
                            child: _NewHereLink(
                              onTap: () => _openSignUp(provider),
                            ),
                          ),
                          16.h.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _FooterLink(
                                'Privacy',
                                () => ExternalLinks.open(
                                  context,
                                  ExternalLinks.privacyPolicy,
                                ),
                              ),
                              Text(
                                '  ·  ',
                                style: AppTextStyles.regular(
                                  fontSize: 13.sp,
                                  color: AuthChrome.subtitle,
                                ),
                              ),
                              _FooterLink(
                                'Help',
                                () => ExternalLinks.open(
                                  context,
                                  ExternalLinks.support,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (provider.isSocialLoginLoading) const FullPageIndicator(),
          ],
        ),
      ),
    );
  }
}

/// Email + password form shown in a slide-up sheet (like Resolute).
class _EmailLoginSheet extends StatefulWidget {
  const _EmailLoginSheet();

  @override
  State<_EmailLoginSheet> createState() => _EmailLoginSheetState();
}

class _EmailLoginSheetState extends State<_EmailLoginSheet> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Consumer<AuthProvider>(
      builder: (context, provider, _) => Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              24.w,
              12.h,
              24.w,
              keyboard + bottomInset + 20.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.divider,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                20.h.verticalSpace,
                Text(
                  'Welcome back',
                  style: AppTextStyles.bold(
                    fontSize: 24.sp,
                    color: AuthChrome.title,
                  ),
                ),
                6.h.verticalSpace,
                Text(
                  'Log in with your email and password.',
                  style: AppTextStyles.regular(
                    fontSize: 15.sp,
                    color: AuthChrome.subtitle,
                  ),
                ),
                22.h.verticalSpace,
                AuthChrome.fieldLabel('Email'),
                8.h.verticalSpace,
                AuthChrome.textField(
                  hintText: 'name@example.com',
                  controller: provider.loginEmailCtr,
                  keyboardType: TextInputType.emailAddress,
                ),
                16.h.verticalSpace,
                Row(
                  children: [
                    Expanded(child: AuthChrome.fieldLabel('Password')),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        provider.forgotPasswordEmailCtr.clear();
                        Navigator.of(context).pop();
                        context.pushNamed(AppRoutes.forgotPasswordScreen.name);
                      },
                      child: Text(
                        'Forgot password?',
                        style: AppTextStyles.semibold(
                          fontSize: 14.sp,
                          color: AuthChrome.link,
                        ),
                      ),
                    ),
                  ],
                ),
                8.h.verticalSpace,
                AuthChrome.textField(
                  hintText: 'Your password',
                  controller: provider.loginPasswordCtr,
                  obscureText: _isObscure,
                  suffixIcon: IconButton(
                    onPressed: () => setState(() => _isObscure = !_isObscure),
                    icon: SvgIcon(
                      _isObscure ? AppAssets.password : AppAssets.eye,
                      size: 22.w,
                      color: AppColors.muted,
                    ),
                  ),
                ),
                22.h.verticalSpace,
                _BigButton(
                  label: 'Log in',
                  gradient: WhyseNight.action,
                  foreground: WhyseNight.sky,
                  onTap: () => provider.loginWithMail(context: context),
                ),
                8.h.verticalSpace,
                Center(
                  child: _NewHereLink(
                    onTap: () {
                      Navigator.of(context).pop();
                      provider.clearLoginFields();
                      context.pushNamed(AppRoutes.signUpScreen.name);
                    },
                  ),
                ),
              ],
            ),
          ),
          if (provider.isLoginLoading)
            const Positioned.fill(child: FullPageIndicator()),
        ],
      ),
    );
  }
}

/// 52pt, fully rounded, thumb-friendly button.
class _BigButton extends StatelessWidget {
  const _BigButton({
    required this.label,
    required this.foreground,
    required this.onTap,
    this.background,
    this.gradient,
    this.border,
    this.icon,
    this.glow = false,
  });

  /// Soft colored halo under the button (main action only).
  final bool glow;

  final String label;
  final Color foreground;
  final VoidCallback onTap;
  final Color? background;
  final Gradient? gradient;
  final Color? border;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(999);
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      // The glow sits outside the Material so it isn't clipped.
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: glow
              ? const [
                  BoxShadow(
                    color: Color(0x6616A6B6),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                    spreadRadius: -6,
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: Ink(
            height: 52,
            decoration: BoxDecoration(
              color: gradient == null ? background : null,
              gradient: gradient,
              borderRadius: radius,
              border: border == null ? null : Border.all(color: border!),
            ),
            child: InkWell(
              borderRadius: radius,
              onTap: onTap,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[icon!, const SizedBox(width: 10)],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.semibold(
                        fontSize: 16,
                        color: foreground,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: AppColors.divider, thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            'or',
            style: AppTextStyles.regular(
              fontSize: 13.sp,
              color: AuthChrome.subtitle,
            ),
          ),
        ),
        Expanded(child: Divider(color: AppColors.divider, thickness: 1)),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink(this.label, this.onTap);

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Text(
          label,
          style: AppTextStyles.regular(
            fontSize: 13.sp,
            color: AuthChrome.subtitle,
          ).copyWith(decoration: TextDecoration.underline),
        ),
      ),
    );
  }
}

/// Fades and lifts its child in once (skipped with Reduce Motion).
class _RiseIn extends StatelessWidget {
  const _RiseIn({
    required this.child,
    this.delay = Duration.zero,
    this.rise = 12,
  });

  final Widget child;
  final Duration delay;

  /// How far below its place the child starts, in logical pixels.
  final double rise;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    final total = const Duration(milliseconds: 600) + delay;
    final start = delay.inMilliseconds / total.inMilliseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: total,
      curve: Interval(start, 1, curve: const Cubic(0.2, 0.8, 0.2, 1)),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, rise * (1 - t)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

/// "New here? Create an account" — opens the sign-up flow.
class _NewHereLink extends StatelessWidget {
  const _NewHereLink({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text.rich(
          TextSpan(
            text: 'New here? ',
            style: AppTextStyles.regular(
              fontSize: 15,
              color: AuthChrome.subtitle,
            ),
            children: [
              TextSpan(
                text: 'Create an account',
                style: AppTextStyles.semibold(
                  fontSize: 15,
                  color: AuthChrome.link,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
