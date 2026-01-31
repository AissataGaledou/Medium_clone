import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Reusable fixed bottom button widget
class FixedBottomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const FixedBottomButton({
    super.key,
    required this.label,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: AppConstants.defaultPadding,
      right: AppConstants.defaultPadding,
      bottom: AppConstants.defaultPadding,
      child: SafeArea(
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppConstants.primaryGreen,
            foregroundColor: foregroundColor ?? AppConstants.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            ),
            elevation: 2,
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: AppConstants.bodyFontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
