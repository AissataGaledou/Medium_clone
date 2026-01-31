import 'package:flutter/material.dart';

/// Application-wide constants
class AppConstants {
  AppConstants._();

  // Colors
  static const primaryGreen = Color(0xFF244800);
  static const white = Colors.white;
  static const black = Colors.black;
  static const grey = Colors.grey;

  // Asset paths
  static const String logoPath = 'asset/images/logoo.png';
  static const String requestPickupImagePath = 'asset/images/try1.png';
  static const String schedulePickupImagePath = 'asset/images/try2.png';

  // Strings
  static const String appName = 'Trycyclo';
  static const String welcomePrefix = 'Welcome';
  static const String completeProfileTitle = 'Complete Your Profile';
  static const String completeProfileDescription =
      'A complete profile builds trust, shows off your skills, and makes it easier for clients to choose and book you with confidence.';
  static const String setupText = 'Set Up';
  static const String discountText = '15% Discount on First 10 pickups';
  static const String choosePickupOptionTitle = 'Choose Pickup Option';
  static const String choosePickupOptionSubtitle =
      'Select a service type to continue. You can schedule one or more for later.';
  static const String requestPickupTitle = 'Request For Pickup';
  static const String schedulePickupTitle = 'Schedule For Pickup';

  // Profile completion
  static const double defaultProfileProgress = 0.4;
  static const int discountPercentage = 15;
  static const int discountPickupCount = 10;

  // Spacing
  static const double defaultPadding = 16.0;
  static const double cardPadding = 20.0;
  static const double iconPadding = 12.0;
  static const double bottomNavSpacing = 100.0;
  static const double sectionSpacing = 24.0;
  static const double smallSpacing = 8.0;

  // Sizes
  static const double cardImageHeight = 220.0;
  static const double progressBarHeight = 8.0;
  static const double borderRadius = 16.0;
  static const double smallBorderRadius = 8.0;
  static const double smallIconSize = 18.0;
  static const double closeIconSize = 20.0;

  // Typography
  static const double titleFontSize = 20.0;
  static const double subtitleFontSize = 14.0;
  static const double cardTitleFontSize = 17.0;
  static const double appBarTitleFontSize = 18.0;
  static const double bodyFontSize = 16.0;
}
