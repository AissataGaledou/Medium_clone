import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppConstants.primaryGreen,
      scaffoldBackgroundColor: AppConstants.white,
      fontFamily: 'Montserrat',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppConstants.primaryGreen,
        brightness: Brightness.light,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppConstants.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppConstants.black),
        titleTextStyle: TextStyle(
          color: AppConstants.black,
          fontWeight: FontWeight.w500,
          fontSize: AppConstants.appBarTitleFontSize,
          fontFamily: 'Montserrat',
        ),
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          fontSize: AppConstants.titleFontSize,
          fontWeight: FontWeight.w600,
          fontFamily: 'Montserrat',
        ),
        bodyMedium: TextStyle(
          fontSize: AppConstants.bodyFontSize,
          fontFamily: 'Montserrat',
        ),
        bodySmall: TextStyle(
          fontSize: AppConstants.subtitleFontSize,
          color: AppConstants.grey,
          fontFamily: 'Montserrat',
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        selectedItemColor: AppConstants.primaryGreen,
        unselectedItemColor: AppConstants.grey,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
