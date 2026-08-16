/// Centralized UI strings.
///
/// Keeping copy here (rather than inline in widgets) makes it easy to audit
/// tone/voice and is a straightforward first step toward localization.
class AppStrings {
  AppStrings._();

  // General
  static const String appName = 'BRIDGE';
  static const String tagline = 'Your AI parenting companion';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String retry = 'Retry';
  static const String done = 'Done';
  static const String save = 'Save';
  static const String back = 'Back';
  static const String continueLabel = 'Continue';
  static const String comingSoon = 'Coming soon';

  // Auth
  static const String continueWithGoogle = 'Continue with Google';
  static const String continueWithApple = 'Continue with Apple';
  static const String continueWithEmail = 'Continue with Email';
  static const String signIn = 'Sign In';
  static const String signUp = 'Sign Up';
  static const String signOut = 'Sign Out';
  static const String createAccount = 'Create Account';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot password?';
  static const String resetPassword = 'Reset Password';
  static const String backToOptions = 'Back to sign-in options';
  static const String backToLogin = 'Back to login';
  static const String dontHaveAccount = "Don't have an account? ";
  static const String alreadyHaveAccount = 'Already have an account? ';
  static const String resetLinkSent =
      "If an account exists for that email, we've sent a password reset link.";

  // Validation
  static const String errorEmailRequired = 'Email is required';
  static const String errorEmailInvalid = 'Enter a valid email address';
  static const String errorPasswordRequired = 'Password is required';
  static const String errorPasswordTooShort =
      'Password must be at least 8 characters';
  static const String errorPasswordMismatch = 'Passwords do not match';
  static const String errorNameRequired = 'Name is required';

  // Auth errors (fallbacks; Firebase-specific messages are mapped in the
  // auth service and take precedence when available).
  static const String errorAuthGeneric =
      'Something went wrong. Please try again.';
  static const String errorAuthNetwork =
      'Network error. Check your connection and try again.';
  static const String errorAuthCancelled = 'Sign-in was cancelled.';

  // Success
  static const String successAccountCreated = 'Account created successfully';
  static const String successSignedIn = 'Signed in successfully';
  static const String successSignedOut = 'Signed out successfully';

  // Tabs
  static const String tabHome = 'Home';
  static const String tabSessions = 'Sessions';
  static const String tabReflection = 'Reflection';
  static const String tabLibrary = 'Library';
  static const String tabProfile = 'Profile';

  // Home
  static const String homeGreetingMorning = 'Good morning';
  static const String homeGreetingAfternoon = 'Good afternoon';
  static const String homeGreetingEvening = 'Good evening';
  static const String homeStartSession = 'Start Session';
  static const String homeGroundingTitle = "Today's Grounding Statement";
  static const String homeTodaysMood = "Today's Mood";

  // Sessions
  static const String sessionsTitle = 'Sessions';
  static const String sessionsNewSession = 'New Session';
  static const String sessionsEmptyTitle = 'No sessions yet';
  static const String sessionsEmptyBody =
      'Start your first session to see your history here.';
  static const String sessionsFilterWeek = 'Past Week';
  static const String sessionsFilterMonth = 'Past Month';
  static const String sessionsFilterAll = 'All Time';

  // Reflection
  static const String reflectionTitle = 'Reflection';
  static const String reflectionMoodTrends = 'Mood Trends';
  static const String reflectionTopEmotions = 'Top Emotions';
  static const String reflectionSessionFrequency = 'Session Frequency';
  static const String reflectionKeyInsights = 'Key Insights';
  static const String reflectionRecommended = 'Recommended for You';
  static const String reflectionEmptyBody =
      'Complete a few sessions to unlock personalized insights.';

  // Library
  static const String libraryTitle = 'Library';
  static const String librarySearchHint = 'Search resources, articles...';
  static const String libraryGrounding = 'Grounding Exercises';
  static const String libraryArticles = 'Articles';
  static const String libraryResources = 'Resources';
  static const String libraryHotlines = 'Support Hotlines';

  // Profile
  static const String profileTitle = 'Profile';
  static const String profileNotifications = 'Notifications';
  static const String profilePrivacy = 'Privacy & Security';
  static const String profilePreferences = 'Preferences';
  static const String profileAppInfo = 'App Info';
  static const String profileHelp = 'Help & Support';
  static const String profileSignOutConfirm =
      'Are you sure you want to sign out?';
}
