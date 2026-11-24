import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:redstreakapp/core/extensions/routes_extensions.dart';
import 'package:redstreakapp/screens/achivements/achivements_screen.dart';
import 'package:redstreakapp/screens/auth/above_16/create_account_screen.dart';
import 'package:redstreakapp/screens/auth/above_16/account_setup/account_setup_screen.dart';
import 'package:redstreakapp/core/constants/app_constants.dart';
import 'package:redstreakapp/screens/auth/above_16/subscription_screen.dart';
import 'package:redstreakapp/screens/auth/above_16/success_screen.dart';
import 'package:redstreakapp/screens/auth/above_16/what_intrest_screen.dart';
import 'package:redstreakapp/screens/auth/enter_age_screen.dart';
import 'package:redstreakapp/screens/auth/forgot_password_screen.dart';
import 'package:redstreakapp/screens/auth/login_screen.dart';
import 'package:redstreakapp/screens/auth/reset_password_screen.dart';
import 'package:redstreakapp/screens/auth/signup_screen.dart';
import 'package:redstreakapp/screens/auth/verify_mail_screen.dart';
import 'package:redstreakapp/screens/explore/explore_screen.dart';
import 'package:redstreakapp/screens/group/add_members_screen.dart';
import 'package:redstreakapp/screens/group/create_group_screen.dart';
import 'package:redstreakapp/screens/group/group_details_screen.dart';
import 'package:redstreakapp/screens/group/group_list_screen.dart';
import 'package:redstreakapp/screens/group/join_group_screen.dart';
import 'package:redstreakapp/screens/group/share_stories_in_group_screen.dart';
import 'package:redstreakapp/screens/profile/add_family_member_screen.dart';
import 'package:redstreakapp/screens/profile/family_members_list_screen.dart';
import 'package:redstreakapp/screens/profile/friends_list_screen.dart';
import 'package:redstreakapp/screens/profile/friends_list_screen_params.dart';
import 'package:redstreakapp/screens/profile/friend_details_screen.dart';
import 'package:redstreakapp/screens/profile/add_friends_screen.dart';
import 'package:redstreakapp/screens/profile/my_saved_series_screen.dart';
import 'package:redstreakapp/screens/profile/user_profile_groups_list_screen.dart';
import 'package:redstreakapp/screens/profile/user_profile_groups_list_screen_params.dart';
import 'package:redstreakapp/screens/profile/user_profile_topics_list_screen.dart';
import 'package:redstreakapp/screens/profile/user_profile_topics_list_screen_params.dart';
import 'package:redstreakapp/screens/group/streak_ranking_screen.dart';
import 'package:redstreakapp/screens/group/view_group_screen.dart';
import 'package:redstreakapp/screens/curiosity_reading/curiosity_reading_screen.dart';
import 'package:redstreakapp/screens/notification/notification_screen.dart';
import 'package:redstreakapp/screens/profile/profile_screen.dart';
import 'package:redstreakapp/screens/profile/your_books_screen.dart';
import 'package:redstreakapp/screens/chat/chat_screen.dart';
import 'package:redstreakapp/screens/search/search_screen.dart';
import 'package:redstreakapp/screens/home/story/custom_story_topic_screen.dart';

import 'package:redstreakapp/screens/home/story/story_goals_screen.dart';
import 'package:redstreakapp/screens/home/story/created_story_reading_screen.dart';
import 'package:redstreakapp/screens/home/story/shared_story_screen.dart';
import 'package:redstreakapp/screens/home/story/random_story_series_screen.dart';
import 'package:redstreakapp/screens/home/story/story_reading_goal_screen.dart';
import 'package:redstreakapp/screens/home/story/story_topics_screen.dart';
import 'package:redstreakapp/screens/home/home_screen.dart';
import 'package:redstreakapp/screens/home/quiz/quiz_completed_screen.dart';
import 'package:redstreakapp/screens/home/quiz/quiz_question_screen.dart';
import 'package:redstreakapp/screens/home/quiz/enter_quiz_number.dart';
import 'package:redstreakapp/screens/home/quiz/start_quiz_screen.dart';
import 'package:redstreakapp/screens/home/story/episode_completed_screen.dart';
import 'package:redstreakapp/screens/home/story/series_completed_screen.dart';
import 'package:redstreakapp/models/home/browse_topic_model.dart';
import 'package:redstreakapp/core/routes/user_routes.dart';
import 'package:redstreakapp/screens/settings/friends_notification_settings.dart';
import 'package:redstreakapp/screens/settings/groups_notification_settings.dart';
import 'package:redstreakapp/screens/settings/reminders_settings_screen.dart';
import 'package:redstreakapp/screens/settings/settings_screen.dart';
import 'package:redstreakapp/screens/settings/preferences_screen.dart';
import 'package:redstreakapp/screens/settings/themes_screen.dart';
import 'package:redstreakapp/screens/settings/settings_notification_screen.dart';
import 'package:redstreakapp/screens/settings/edit_profile_screen.dart';
import 'package:redstreakapp/screens/settings/verify_profile_contact_screen.dart';
import 'package:redstreakapp/screens/settings/edit_interests_screen.dart';
import 'package:redstreakapp/screens/your_book/book_details_screen.dart';

import '../../screens/auth/below_16/consent_status_screen.dart';
import '../../screens/auth/below_16/parent_email_screen.dart';
import '../../screens/dashboard.dart';
import '../../screens/home/story/story_interest_screen.dart';
import '../../screens/home/story/home_ideas_list.dart';
import '../../screens/home/my_story_ideas_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../models/home/story_models/story_model.dart';

class AppRouter {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();
  static final RouteObserver<ModalRoute<void>> routeObserver =
      RouteObserver<ModalRoute<void>>();

  static StatefulNavigationShell? indexedStackNavigationShell;

  static final GoRouter goRouter = GoRouter(
    navigatorKey: rootNavigatorKey,
    observers: [routeObserver],

    initialLocation: AppRoutes.splashScreen.path,
    routes: [
      ...routes,
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          indexedStackNavigationShell = navigationShell;
          return UserDashBoard(
            // key: state.pageKey,
            navigationShell: indexedStackNavigationShell!,
          );
        },
        branches: <StatefulShellBranch>[
          //* Home tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.homeScreen.path,
                name: AppRoutes.homeScreen.name,
                builder: (context, state) => HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              // GoRoute(
              //   path: AppRoutes.findYourBooksScreen.path,
              //   name: AppRoutes.findYourBooksScreen.name,
              //   builder: (context, state) => FindYourBooksScreen(),
              // ),
              GoRoute(
                path: AppRoutes.exploreScreen.path,
                name: AppRoutes.exploreScreen.name,
                builder: (context, state) => ExploreScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              // GoRoute(
              //   path: AppRoutes.practiceZoneScreen.path,
              //   name: AppRoutes.practiceZoneScreen.name,
              //   builder: (context, state) => PracticeZoneSection(),
              // ),
              GoRoute(
                path: AppRoutes.achivementsScreen.path,
                name: AppRoutes.achivementsScreen.name,
                builder: (context, state) => AchivementsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.chatScreen.path,
                name: AppRoutes.chatScreen.name,
                builder: (context, state) => const ChatScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  static final List<RouteBase> routes = [
    GoRoute(
      path: AppRoutes.splashScreen.path,
      name: AppRoutes.splashScreen.name,
      builder: (context, state) {
        return SplashScreen();
      },
    ),

    GoRoute(
      path: AppRoutes.loginScreen.path,
      name: AppRoutes.loginScreen.name,
      // Fade in over the splash: both share the aurora sky, and the Whyse
      // mark (a Hero) glides from the splash centre up into the login sky.
      pageBuilder: (context, state) => CustomTransitionPage<void>(
        key: state.pageKey,
        transitionDuration: const Duration(milliseconds: 700),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        child: const LoginScreen(),
        transitionsBuilder: (context, animation, secondary, child) =>
            FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.easeOut,
              ),
              child: child,
            ),
      ),
    ),
    GoRoute(
      path: AppRoutes.signUpScreen.path,
      name: AppRoutes.signUpScreen.name,
      builder: (context, state) {
        return SignupScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.enterAgeScreen.path,
      name: AppRoutes.enterAgeScreen.name,
      builder: (context, state) {
        return AgeEntryScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.createAccountScreen.path,
      name: AppRoutes.createAccountScreen.name,
      builder: (context, state) {
        final String status = (state.extra as String?) ?? "false";

        return CreateAccountScreen(consentStatus: status);
      },
    ),

    //* Below 16 Routes
    GoRoute(
      path: AppRoutes.parentEmailScreen.path,
      name: AppRoutes.parentEmailScreen.name,
      builder: (context, state) {
        return ParentEmailScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.consentStatusScreen.path,
      name: AppRoutes.consentStatusScreen.name,
      builder: (context, state) {
        return ConsentStatusScreen();
      },
    ),
    //* Onboarding Routes
    GoRoute(
      path: AppRoutes.profileInfoScreen.path,
      name: AppRoutes.profileInfoScreen.name,
      builder: (context, state) => const AccountSetupScreen(),
    ),
    GoRoute(
      path: AppRoutes.accountSetupScreen.path,
      name: AppRoutes.accountSetupScreen.name,
      builder: (context, state) {
        final step = state.extra as String?;
        return AccountSetupScreen(initialStep: step);
      },
    ),
    GoRoute(
      path: AppRoutes.readingGoalScreen.path,
      name: AppRoutes.readingGoalScreen.name,
      builder: (context, state) => const AccountSetupScreen(
        initialStep: AppConstants.readingGoal,
      ),
    ),
    GoRoute(
      path: AppRoutes.interestsScreen.path,
      name: AppRoutes.interestsScreen.name,
      builder: (context, state) => const AccountSetupScreen(
        initialStep: AppConstants.interest,
      ),
    ),
    GoRoute(
      path: AppRoutes.topicsScreen.path,
      name: AppRoutes.topicsScreen.name,
      builder: (context, state) => const AccountSetupScreen(
        initialStep: AppConstants.topics,
      ),
    ),
    GoRoute(
      path: AppRoutes.successScreen.path,
      name: AppRoutes.successScreen.name,
      builder: (context, state) {
        return SuccessScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.subscriptionScreen.path,
      name: AppRoutes.subscriptionScreen.name,
      builder: (context, state) {
        return SubScriptionScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.enterQuizNumbersScreen.path,
      name: AppRoutes.enterQuizNumbersScreen.name,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return EnterQuizNumbersScreen(
          storyId: extra["storyId"] as String? ?? '',
        );
      },
    ),
    GoRoute(
      path: AppRoutes.startQuizScreen.path,
      name: AppRoutes.startQuizScreen.name,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return StartQuizScreen(
          storyId: extra["storyId"] as String? ?? "",
          storyTitle: extra["storyTitle"] as String? ?? "",
          storyImageUrl: extra["storyImageUrl"] as String?,
          storyIdeaId: extra["storyIdeaId"] as String?,
          fromContinueReading: extra["fromContinueReading"] == true,
          continueReadingTopicId: extra["continueReadingTopicId"]
              ?.toString()
              .trim(),
          episodeNumber: extra['episodeNumber'] is int
              ? extra['episodeNumber'] as int
              : int.tryParse(extra['episodeNumber']?.toString() ?? '') ?? 1,
          seriesTitle: extra['seriesTitle']?.toString(),
          totalEpisodes: extra['totalEpisodes'] is int
              ? extra['totalEpisodes'] as int
              : int.tryParse(extra['totalEpisodes']?.toString() ?? '') ?? 0,
          topicId: extra['topicId']?.toString().trim(),
        );
      },
    ),

    GoRoute(
      path: AppRoutes.quizQuestionScreen.path,
      name: AppRoutes.quizQuestionScreen.name,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final quizzes = extra?['quizzes'] as List<StoryQuiz>? ?? [];
        final storyTitle = extra?['storyTitle'] as String? ?? "";
        final storyImageUrl = extra?['storyImageUrl'] as String?;
        return QuizQuestionScreen(
          quizzes: quizzes,
          storyTitle: storyTitle,
          storyImageUrl: storyImageUrl,
          storyIdeaId: extra?['storyIdeaId'] as String?,
          storyId: extra?['storyId'] as String?,
          fromContinueReading: extra?['fromContinueReading'] == true,
          continueReadingTopicId: extra?['continueReadingTopicId']
              ?.toString()
              .trim(),
          episodeNumber: extra?['episodeNumber'] is int
              ? extra!['episodeNumber'] as int
              : int.tryParse(extra?['episodeNumber']?.toString() ?? '') ?? 1,
          seriesTitle: extra?['seriesTitle']?.toString(),
          totalEpisodes: extra?['totalEpisodes'] is int
              ? extra!['totalEpisodes'] as int
              : int.tryParse(extra?['totalEpisodes']?.toString() ?? '') ?? 0,
          topicId: extra?['topicId']?.toString().trim(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.quizCompletedScreen.path,
      name: AppRoutes.quizCompletedScreen.name,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final score = extra?['score'] as int? ?? 0;
        final total = extra?['total'] as int? ?? 0;
        final storyTitle = extra?['storyTitle'] as String? ?? "";
        final storyImageUrl = extra?['storyImageUrl'] as String?;
        return QuizCompletedScreen(
          score: score,
          total: total,
          storyTitle: storyTitle,
          storyImageUrl: storyImageUrl,
          storyIdeaId: extra?['storyIdeaId'] as String?,
          storyId: extra?['storyId'] as String?,
          fromContinueReading: extra?['fromContinueReading'] == true,
          continueReadingTopicId: extra?['continueReadingTopicId']
              ?.toString()
              .trim(),
          episodeNumber: extra?['episodeNumber'] is int
              ? extra!['episodeNumber'] as int
              : int.tryParse(extra?['episodeNumber']?.toString() ?? '') ?? 1,
          seriesTitle: extra?['seriesTitle']?.toString(),
          totalEpisodes: extra?['totalEpisodes'] is int
              ? extra!['totalEpisodes'] as int
              : int.tryParse(extra?['totalEpisodes']?.toString() ?? '') ?? 0,
          topicId: extra?['topicId']?.toString().trim(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.episodeCompletedScreen.path,
      name: AppRoutes.episodeCompletedScreen.name,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? const {};
        return EpisodeCompletedScreen(
          storyId: extra['storyId']?.toString() ?? '',
          storyTitle: extra['storyTitle']?.toString() ?? '',
          storyImageUrl: extra['storyImageUrl']?.toString(),
          storyIdeaId: extra['storyIdeaId']?.toString(),
          seriesTitle: extra['seriesTitle']?.toString(),
          episodeNumber: extra['episodeNumber'] is int
              ? extra['episodeNumber'] as int
              : int.tryParse(extra['episodeNumber']?.toString() ?? '') ?? 1,
          completedEpisodes: extra['completedEpisodes'] is int
              ? extra['completedEpisodes'] as int
              : int.tryParse(extra['completedEpisodes']?.toString() ?? '') ?? 1,
          totalEpisodes: extra['totalEpisodes'] is int
              ? extra['totalEpisodes'] as int
              : int.tryParse(extra['totalEpisodes']?.toString() ?? '') ?? 0,
          progressPercent: extra['progressPercent'] is int
              ? extra['progressPercent'] as int
              : int.tryParse(extra['progressPercent']?.toString() ?? '') ?? 0,
          sparksPoints: extra['sparksPoints'] is int
              ? extra['sparksPoints'] as int
              : int.tryParse(extra['sparksPoints']?.toString() ?? '') ?? 20,
          fromContinueReading: extra['fromContinueReading'] == true,
          continueReadingTopicId: extra['continueReadingTopicId']
              ?.toString()
              .trim(),
          topicId: extra['topicId']?.toString().trim(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.seriesCompletedScreen.path,
      name: AppRoutes.seriesCompletedScreen.name,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>? ?? const {};
        return SeriesCompletedScreen(
          seriesTitle: extra['seriesTitle']?.toString() ?? 'Series',
          storyImageUrl: extra['storyImageUrl']?.toString(),
          totalEpisodes: extra['totalEpisodes'] is int
              ? extra['totalEpisodes'] as int
              : int.tryParse(extra['totalEpisodes']?.toString() ?? '') ?? 0,
          completedEpisodes: extra['completedEpisodes'] is int
              ? extra['completedEpisodes'] as int
              : int.tryParse(extra['completedEpisodes']?.toString() ?? '') ?? 0,
          sparksPoints: extra['sparksPoints'] is int
              ? extra['sparksPoints'] as int
              : int.tryParse(extra['sparksPoints']?.toString() ?? '') ?? 100,
          topicId: extra['topicId']?.toString(),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.whatInterestScreen.path,
      name: AppRoutes.whatInterestScreen.name,
      builder: (context, state) {
        return WhatInterestScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.forgotPasswordScreen.path,
      name: AppRoutes.forgotPasswordScreen.name,
      builder: (context, state) {
        return ForgotPasswordScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.verifyOtpScreen.path,
      name: AppRoutes.verifyOtpScreen.name,
      builder: (context, state) {
        return VerifyOtpScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.resetPasswordScreen.path,
      name: AppRoutes.resetPasswordScreen.name,
      builder: (context, state) {
        final bool status = (state.extra as bool?) ?? false;
        return ResetPasswordScreen(isVerified: status);
      },
    ),
    GoRoute(
      path: AppRoutes.storyGoalsScreen.path,
      name: AppRoutes.storyGoalsScreen.name,
      redirect: _storyCreationRedirect,
      builder: (context, state) {
        final extra = state.extra;
        final openedFromCreatedIdeas =
            extra is Map && extra['openedFromCreatedIdeas'] == true;
        return StoryGoalsScreen(openedFromCreatedIdeas: openedFromCreatedIdeas);
      },
    ),
    GoRoute(
      path: AppRoutes.storyInterestScreen.path,
      name: AppRoutes.storyInterestScreen.name,
      redirect: _storyCreationRedirect,
      builder: (context, state) {
        return StoryInterestsScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.customTopicScreen.path,
      name: AppRoutes.customTopicScreen.name,
      redirect: _storyCreationRedirect,
      builder: (context, state) {
        return CustomStoryTopicScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.storyTopicsScreen.path,
      name: AppRoutes.storyTopicsScreen.name,
      redirect: _storyCreationRedirect,
      builder: (context, state) {
        return StoryTopicsScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.storyReadingGoalScreen.path,
      name: AppRoutes.storyReadingGoalScreen.name,
      redirect: _storyCreationRedirect,
      builder: (context, state) {
        return StoryReadingGoalScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.goalsScreen.path,
      name: AppRoutes.goalsScreen.name,
      builder: (context, state) => const AccountSetupScreen(
        initialStep: AppConstants.goals,
      ),
    ),
    GoRoute(
      path: AppRoutes.createdStorySummaryScreen.path,
      name: AppRoutes.createdStorySummaryScreen.name,
      builder: (context, state) {
        final extra = state.extra;
        final topicId = extra is String ? extra : null;
        return MyStoryIdeasScreen(initialTopicId: topicId);
      },
    ),
    GoRoute(
      path: AppRoutes.storyIdeasScreen.path,
      name: AppRoutes.storyIdeasScreen.name,
      builder: (context, state) {
        return const HomeIdeasListScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.storyReadingScreen.path,
      name: AppRoutes.storyReadingScreen.name,
      // onExit: (context, state) async {
      // },
      builder: (context, state) {
        return const CreatedStoryReadingScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.createdStoryReadingScreen.path,
      name: AppRoutes.createdStoryReadingScreen.name,
      builder: (context, state) {
        final extra = state.extra;
        String? storyIdeaId;
        int initialPageIndex = 0;
        int? initialConfirmedPageIndex;
        var fromContinueReading = false;
        String? continueReadingTopicId;
        bool? resumeStoryIsGenerated;
        if (extra is Map<String, dynamic>) {
          storyIdeaId = extra["storyIdeaId"]?.toString();
          initialPageIndex = extra["initialPageIndex"] is int
              ? extra["initialPageIndex"] as int
              : 0;
          final rawConfirmed = extra["initialConfirmedPageIndex"];
          if (rawConfirmed is int) {
            initialConfirmedPageIndex = rawConfirmed;
          } else if (rawConfirmed != null) {
            initialConfirmedPageIndex = int.tryParse(rawConfirmed.toString());
          }
          fromContinueReading = extra["fromContinueReading"] == true;
          continueReadingTopicId = extra["continueReadingTopicId"]
              ?.toString()
              .trim();
          if (continueReadingTopicId != null &&
              continueReadingTopicId.isEmpty) {
            continueReadingTopicId = null;
          }
          final rawGen = extra["resumeStoryIsGenerated"];
          if (rawGen is bool) {
            resumeStoryIsGenerated = rawGen;
          } else if (rawGen != null) {
            resumeStoryIsGenerated =
                rawGen == true || rawGen.toString() == 'true';
          }
        }
        return CreatedStoryReadingScreen(
          storyIdeaId: storyIdeaId,
          initialPageIndex: initialPageIndex,
          initialConfirmedPageIndex: initialConfirmedPageIndex,
          fromContinueReading: fromContinueReading,
          continueReadingTopicId: continueReadingTopicId,
          resumeStoryIsGenerated: resumeStoryIsGenerated,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.sharedStoryScreen.path,
      name: AppRoutes.sharedStoryScreen.name,
      onExit: (context, state) async {
        return SharedStoryScreen.shouldAllowPop(context);
      },
      builder: (context, state) {
        return const SharedStoryScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.randomStorySeriesScreen.path,
      name: AppRoutes.randomStorySeriesScreen.name,
      builder: (context, state) {
        final extra = state.extra;
        final isFromSearch = extra is Map && extra["progress"] != null;
        final progressResponse = isFromSearch
            ? (extra["progress"] as Map<String, dynamic>)
            : (extra as Map<String, dynamic>? ?? {});
        BrowseTopicModel? searchTopic;
        if (isFromSearch && extra["searchTopic"] != null) {
          try {
            final map = extra["searchTopic"];
            searchTopic = map is Map
                ? BrowseTopicModel.fromJson(Map<String, dynamic>.from(map))
                : null;
          } catch (_) {
            searchTopic = null;
          }
        }
        return RandomTopicReadingScreen(
          progressResponse: progressResponse,
          searchTopic: searchTopic,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.yourBooksScreen.path,
      name: AppRoutes.yourBooksScreen.name,
      builder: (context, state) {
        return const YourEBooksScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.createdIdeasListScreen.path,
      name: AppRoutes.createdIdeasListScreen.name,
      builder: (context, state) {
        final extra = state.extra;
        final preferGeneratedData =
            extra is Map && extra['preferGeneratedData'] == true;
        return MyStoryIdeasScreen(preferGeneratedData: preferGeneratedData);
      },
    ),
    GoRoute(
      path: AppRoutes.bookDetailsScreen.path,
      name: AppRoutes.bookDetailsScreen.name,
      builder: (context, state) {
        return const BookDetailsScreen();
      },
    ),
    GoRoute(
      path: AppRoutes.searchScreen.path,
      name: AppRoutes.searchScreen.name,
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: AppRoutes.notificationScreen.path,
      name: AppRoutes.notificationScreen.name,
      builder: (context, state) => const NotificationScreen(),
    ),
    GoRoute(
      path: AppRoutes.homeAchivementsScreen.path,
      name: AppRoutes.homeAchivementsScreen.name,
      parentNavigatorKey: AppRouter.rootNavigatorKey,
      builder: (context, state) =>
          const AchivementsScreen(showBackButton: true),
    ),
    GoRoute(
      path: AppRoutes.profileScreen.path,
      name: AppRoutes.profileScreen.name,
      builder: (context, state) => ProfileScreen(),
      routes: [
        GoRoute(
          path: AppRoutes.settingsScreen.name,
          name: AppRoutes.settingsScreen.name,
          builder: (context, state) {
            return const SettingsScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.preferencesScreen.name,
          name: AppRoutes.preferencesScreen.name,
          builder: (context, state) {
            return const PreferencesScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.themesScreen.name,
          name: AppRoutes.themesScreen.name,
          builder: (context, state) {
            return const ThemesScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.settingsNotificationScreen.name,
          name: AppRoutes.settingsNotificationScreen.name,
          builder: (context, state) {
            return const SettingsNotificationScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.editProfileScreen.name,
          name: AppRoutes.editProfileScreen.name,
          builder: (context, state) {
            return const EditProfileScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.verifyProfileContactScreen.name,
          name: AppRoutes.verifyProfileContactScreen.name,
          builder: (context, state) {
            final extra = state.extra as Map<String, dynamic>?;
            final kind = extra?['kind']?.toString() ?? 'email';
            final destination = extra?['destination']?.toString() ?? '';
            final otpLen = extra?['otpLength'] is int
                ? extra!['otpLength'] as int
                : 6;
            return VerifyProfileContactScreen(
              kind: kind,
              destination: destination,
              otpLength: otpLen.clamp(4, 8),
            );
          },
        ),
        GoRoute(
          path: AppRoutes.remindersSettingsScreen.name,
          name: AppRoutes.remindersSettingsScreen.name,
          builder: (context, state) {
            return const RemindersSettingsScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.friendsNotificationSettingsScreen.name,
          name: AppRoutes.friendsNotificationSettingsScreen.name,
          builder: (context, state) {
            return const FriendsNotificationSettingsScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.groupsNotificationSettingsScreen.name,
          name: AppRoutes.groupsNotificationSettingsScreen.name,
          builder: (context, state) {
            return const GroupsNotificationSettingsScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.createGroupScreen.name,
          name: AppRoutes.createGroupScreen.name,
          builder: (context, state) {
            return const CreateGroupScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.addMembersScreen.name,
          name: AppRoutes.addMembersScreen.name,
          builder: (context, state) {
            final extra = state.extra;
            if (extra is AddMembersScreenArgs) {
              return AddMembersScreen(
                groupId: extra.groupId,
                title: extra.title,
              );
            }
            return AddMembersScreen(groupId: extra as String);
          },
        ),
        GoRoute(
          path: AppRoutes.groupListScreen.name,
          name: AppRoutes.groupListScreen.name,
          builder: (context, state) {
            return const GroupListScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.viewGroupScreen.name,
          name: AppRoutes.viewGroupScreen.name,
          builder: (context, state) {
            return ViewGroupScreen(
              params: state.extra as GroupDetailsScreenParams,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.groupDetailsScreen.name,
          name: AppRoutes.groupDetailsScreen.name,
          builder: (context, state) {
            return GroupDetailsScreen(
              params: state.extra as GroupDetailsScreenParams,
            );
          },
        ),
        GoRoute(
          path: AppRoutes.streakRankingScreen.name,
          name: AppRoutes.streakRankingScreen.name,
          builder: (context, state) {
            return const StreakRankingScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.joinGroupScreen.name,
          name: AppRoutes.joinGroupScreen.name,
          builder: (context, state) {
            return const JoinGroupScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.curiosityReadingScreen.name,
          name: AppRoutes.curiosityReadingScreen.name,
          builder: (context, state) {
            return const CuriosityReadingScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.shareStoriesInGroupScreen.name,
          name: AppRoutes.shareStoriesInGroupScreen.name,
          builder: (context, state) {
            final groupId = state.extra as String? ?? '';
            return ShareStoriesInGroupScreen(groupId: groupId);
          },
        ),
        GoRoute(
          path: AppRoutes.friendsListScreen.name,
          name: AppRoutes.friendsListScreen.name,
          builder: (context, state) {
            final params = state.extra as FriendsListScreenParams?;
            return FriendsListScreen(params: params);
          },
        ),
        GoRoute(
          path: AppRoutes.userProfileGroupsListScreen.name,
          name: AppRoutes.userProfileGroupsListScreen.name,
          builder: (context, state) {
            final params = state.extra as UserProfileGroupsListScreenParams?;
            if (params == null) {
              return const Scaffold(
                body: Center(child: Text('Groups not found')),
              );
            }
            return UserProfileGroupsListScreen(params: params);
          },
        ),
        GoRoute(
          path: AppRoutes.userProfileTopicsListScreen.name,
          name: AppRoutes.userProfileTopicsListScreen.name,
          builder: (context, state) {
            final params = state.extra as UserProfileTopicsListScreenParams?;
            if (params == null) {
              return const Scaffold(
                body: Center(child: Text('Topics not found')),
              );
            }
            return UserProfileTopicsListScreen(params: params);
          },
        ),
        GoRoute(
          path: AppRoutes.familyMembersListScreen.name,
          name: AppRoutes.familyMembersListScreen.name,
          builder: (context, state) => const FamilyMembersListScreen(),
        ),
        GoRoute(
          path: AppRoutes.addFamilyMemberScreen.name,
          name: AppRoutes.addFamilyMemberScreen.name,
          builder: (context, state) => const AddFamilyMemberScreen(),
        ),
        GoRoute(
          path: AppRoutes.friendDetailsScreen.name,
          name: AppRoutes.friendDetailsScreen.name,
          builder: (context, state) {
            final params = state.extra as FriendDetailsScreenParams?;
            if (params == null) {
              return const Scaffold(
                body: Center(child: Text('Friend not found')),
              );
            }
            return FriendDetailsScreen(params: params);
          },
        ),
        GoRoute(
          path: AppRoutes.addFriendsScreen.name,
          name: AppRoutes.addFriendsScreen.name,
          builder: (context, state) {
            return const AddFriendsScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.editInterestsScreen.name,
          name: AppRoutes.editInterestsScreen.name,
          builder: (context, state) {
            return const EditInterestsScreen();
          },
        ),
        GoRoute(
          path: AppRoutes.mySavedSeriesScreen.name,
          name: AppRoutes.mySavedSeriesScreen.name,
          builder: (context, state) {
            return const MySavedSeriesScreen();
          },
        ),
      ],
    ),
  ];
}

/// Sends users back to Home while user story creation is turned off
/// (see [AppConstants.userStoryCreationEnabled]).
String? _storyCreationRedirect(BuildContext context, GoRouterState state) =>
    AppConstants.userStoryCreationEnabled ? null : AppRoutes.homeScreen.path;
