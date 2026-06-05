class AppConstants {
  AppConstants._();

  static const String appName = 'Spendly';
  static const String tagline = 'Your AI-powered pocket money companion';

  // Route names
  static const String splashRoute = '/';
  static const String onboardingRoute = '/onboarding';
  static const String getStartedRoute = '/get-started';
  static const String loginRoute = '/login';
  static const String signupRoute = '/signup';
  static const String homeRoute = '/home';
  static const String recentActivityRoute = '/recent-activity';
  static const String budgetRoute = '/budget';
  static const String addBudgetRoute = '/add-budget';
  static const String addExpenseRoute = '/add-expense';
  static const String transferRoute = '/transfer';
  static const String savingsRoute = '/savings';
  static const String aiInsightsRoute = '/ai-insights';
  static const String profileRoute = '/profile';
  static const String personalInfoRoute = '/personal-info';
  static const String linkedBanksRoute = '/linked-banks';
  static const String securityRoute = '/security';
  static const String preferencesRoute = '/preferences';
  static const String moreOptionsRoute = '/more-options';

  // Storage keys
  static const String onboardingSeenKey = 'onboarding_seen';
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';

  // OpenAI
  static const String openAiEndpoint = 'https://api.openai.com/v1/chat/completions';
  static const String openAiModel = 'gpt-4o-mini';

  // Default values
  static const double defaultMonthlyBudget = 2000.0;
  static const double defaultAlertThreshold = 0.8;
}
