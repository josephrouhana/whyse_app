import 'package:redstreakapp/core/utils/app_imports.dart';
import 'package:redstreakapp/core/utils/external_links.dart';
import 'package:redstreakapp/core/widgets/loading_dialog.dart';
import 'package:redstreakapp/services/profile/profile_service.dart';
import 'package:redstreakapp/providers/auth/auth_provider.dart';
import 'package:redstreakapp/providers/theme/app_theme_provider.dart';
import 'package:redstreakapp/screens/settings/widget/settings_chrome.dart';
import 'package:redstreakapp/screens/settings/widget/text_with_switch.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;

    return SettingsScaffold(
      title: 'Settings',
      bottom: Padding(
        padding: EdgeInsets.fromLTRB(20, 8, 20, bottom + 12),
        child: Consumer<AuthProvider>(
          builder: (context, provider, _) {
            return GestureDetector(
              onTap: provider.isLogOutLoading
                  ? null
                  : () {
                      provider.logOutUser(
                        onSuccess: () {
                          context.goNamed(AppRoutes.loginScreen.name);
                        },
                      );
                    },
              child: Container(
                height: 56,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: settingsSignOut,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: provider.isLogOutLoading
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : AppText(
                        text: 'Sign Out',
                        style: AppTextStyles.semibold(
                          fontSize: 17,
                          color: Colors.white,
                        ),
                      ),
              ),
            );
          },
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 12),
        children: [
          const SettingsSectionLabel('Account'),
          const SizedBox(height: 6),
          SettingsNavRow(
            title: 'Preferences',
            onTap: () => context.pushNamed(AppRoutes.preferencesScreen.name),
          ),
          SettingsNavRow(
            title: 'Profile',
            onTap: () => context.pushNamed(AppRoutes.editProfileScreen.name),
          ),
          SettingsNavRow(
            title: 'Notifications',
            onTap: () =>
                context.pushNamed(AppRoutes.settingsNotificationScreen.name),
          ),
          // 'Curriculum' hidden: it has no screen yet (dead buttons get
          // apps rejected in review).
          // SettingsNavRow(title: 'Curriculum', onTap: () {}),
          TextWithSwitch(
            title: 'Theme',
            value: context.watch<AppThemeProvider>().isDark,
            onChanged: (isDark) {
              context.read<AppThemeProvider>().setBrightness(
                isDark ? Brightness.dark : Brightness.light,
              );
            },
          ),
          SettingsNavRow(
            title: 'Delete Account',
            onTap: () => _confirmAndDeleteAccount(context),
          ),
          const SizedBox(height: 6),
          const SettingsDivider(),
          const SizedBox(height: 18),
          const SettingsSectionLabel('Support'),
          const SizedBox(height: 6),
          SettingsNavRow(
            title: 'Help Centre',
            onTap: () => ExternalLinks.open(context, ExternalLinks.support),
          ),
          SettingsNavRow(
            title: 'Feedback',
            onTap: () =>
                ExternalLinks.open(context, ExternalLinks.feedbackEmail),
          ),
          SettingsNavRow(
            title: 'Privacy Policy',
            onTap: () =>
                ExternalLinks.open(context, ExternalLinks.privacyPolicy),
          ),
        ],
      ),
    );
  }
}

/// Asks for confirmation, deletes the account on the server, then clears
/// local data and returns to the login screen (App Store guideline 5.1.1(v)).
Future<void> _confirmAndDeleteAccount(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Delete your account?'),
      content: const Text(
        'This permanently deletes your Whyse account, profile, reading '
        'progress, streaks, chat history, friends and family links. '
        'Groups you own pass to another member. This cannot be undone.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(foregroundColor: settingsSignOut),
          child: const Text('Delete'),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;

  showLoadingDialog(context);
  final result = await ProfileService().deleteAccount();
  if (!context.mounted) return;
  Navigator.of(context, rootNavigator: true).pop(); // close loading dialog

  result.fold(
    (error) => AppToast.error(
      context,
      error.errorMsg.isNotEmpty
          ? error.errorMsg
          : 'Could not delete your account. Please try again',
    ),
    (_) {
      AppToast.success(context, 'Your account has been deleted');
      final router = GoRouter.of(context);
      context.read<AuthProvider>().logOutUser(
        onSuccess: () => router.goNamed(AppRoutes.loginScreen.name),
      );
    },
  );
}
