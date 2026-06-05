import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'constants.dart';

// Import all screen shells (will be created by subagents)
import '../presentation/screens/splash/splash_screen.dart';
import '../presentation/screens/onboarding/onboarding_screen.dart';
import '../presentation/screens/onboarding/get_started_screen.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/signup_screen.dart';
import '../presentation/screens/home/home_screen.dart';
import '../presentation/screens/home/recent_activity_screen.dart';
import '../presentation/screens/budget/budget_screen.dart';
import '../presentation/screens/budget/add_budget_screen.dart';
import '../presentation/screens/expense/add_expense_screen.dart';
import '../presentation/screens/transfer/transfer_screen.dart';
import '../presentation/screens/savings/savings_screen.dart';
import '../presentation/screens/ai_insights/ai_insights_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/profile/personal_info_screen.dart';
import '../presentation/screens/profile/linked_banks_screen.dart';
import '../presentation/screens/profile/security_screen.dart';
import '../presentation/screens/profile/preferences_screen.dart';
import '../presentation/screens/profile/more_options_screen.dart';
import '../presentation/screens/home/main_scaffold.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppConstants.splashRoute,
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: AppConstants.splashRoute,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppConstants.onboardingRoute,
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: AppConstants.getStartedRoute,
      builder: (context, state) => const GetStartedScreen(),
    ),
    GoRoute(
      path: AppConstants.loginRoute,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppConstants.signupRoute,
      builder: (context, state) => const SignupScreen(),
    ),
    // Main scaffold with bottom nav (shell route)
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => MainScaffold(child: child),
      routes: [
        GoRoute(
          path: AppConstants.homeRoute,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppConstants.budgetRoute,
          builder: (context, state) => const BudgetScreen(),
        ),
        GoRoute(
          path: AppConstants.savingsRoute,
          builder: (context, state) => const SavingsScreen(),
        ),
        GoRoute(
          path: AppConstants.profileRoute,
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),
    // Full-screen routes (no bottom nav)
    GoRoute(
      path: AppConstants.recentActivityRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const RecentActivityScreen(),
    ),
    GoRoute(
      path: AppConstants.addExpenseRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const AddExpenseScreen(),
    ),
    GoRoute(
      path: AppConstants.transferRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const TransferScreen(),
    ),
    GoRoute(
      path: AppConstants.addBudgetRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const AddBudgetScreen(),
    ),
    GoRoute(
      path: AppConstants.aiInsightsRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const AiInsightsScreen(),
    ),
    GoRoute(
      path: AppConstants.personalInfoRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const PersonalInfoScreen(),
    ),
    GoRoute(
      path: AppConstants.linkedBanksRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const LinkedBanksScreen(),
    ),
    GoRoute(
      path: AppConstants.securityRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SecurityScreen(),
    ),
    GoRoute(
      path: AppConstants.preferencesRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const PreferencesScreen(),
    ),
    GoRoute(
      path: AppConstants.moreOptionsRoute,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const MoreOptionsScreen(),
    ),
  ],
);
