class AppStrings {
  AppStrings._();

  static const String appName = 'VitalFit';
  static const String tagline = 'Your health, your journey.';

  // Onboarding
  static const List<Map<String, String>> onboardingData = [
    {
      'title': 'Track Your\nHealth & Fitness',
      'subtitle':
          'Monitor calories, steps, sleep, and vitals — all in one beautifully designed space.',
    },
    {
      'title': 'Scan What\nYou Consume',
      'subtitle':
          'Instantly analyse ingredients in food and cosmetic products and know what goes into your body.',
    },
    {
      'title': 'Built For\nEvery Stage of Life',
      'subtitle':
          'Whether you\'re a senior, a woman, or a man — VitalFit adapts to your unique health needs.',
    },
  ];

  // Mode selection
  static const String choosePath = 'Who are you?';
  static const String choosePathSub =
      'Personalise your experience by selecting the mode that fits you best.';
  static const String seniorMode = 'Senior';
  static const String seniorModeSub = '60+ years · Ayushman, memory & safety';
  static const String femaleMode = 'Adult Female';
  static const String femaleModeSub = 'Cycle tracking, wellness & nutrition';
  static const String maleMode = 'Adult Male';
  static const String maleModeSub = 'Fitness, recovery & performance';

  // Auth
  static const String getStarted = 'Get Started';
  static const String login = 'Log In';
  static const String skip = 'Skip';
  static const String next = 'Next';
  static const String continueText = 'Continue';
}
