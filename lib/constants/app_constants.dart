class AppConstants {
  // Padding & Spacing
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  // Font Sizes
  static const double fontSmall = 12.0;
  static const double fontMedium = 14.0;
  static const double fontBase = 16.0;
  static const double fontLarge = 18.0;
  static const double fontXLarge = 20.0;
  static const double fontXXLarge = 24.0;
  static const double fontHuge = 32.0;

  // Animation Duration
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // Order Stage Duration
  static const Duration placedDuration = Duration(seconds: 30);
  static const Duration preparingDuration = Duration(minutes: 5);
  static const Duration outForDeliveryDuration = Duration(minutes: 8);

  // Swipe to Order Threshold
  static const double swipeThreshold = 0.75;

  // Image Assets
  static const String logoPath = 'assets/images/logo.png';
  static const String splashPath = 'assets/images/splash.png';

  // Audio Assets
  static const String successAudioPath = 'successed-295058.mp3';

  // Network Timeouts
  static const Duration networkTimeout = Duration(seconds: 30);

  // Pagination
  static const int itemsPerPage = 10;
}
