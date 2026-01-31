import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

/// Reusable sell waste button widget
class SellWasteButton extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback? onPressed;
  final bool showIndicator; // New parameter to show indicator on button

  const SellWasteButton({
    super.key,
    required this.isEnabled,
    this.onPressed,
    this.showIndicator = false, // Default to false
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppConstants.primaryGreen.withOpacity(0.1),
          foregroundColor: const Color(0xFF284800), // #284800 text color
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
            side: const BorderSide(
              color: Color(0xFF284800), // #284800 border color
              width: 2.0, // 2px border width
            ),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '\$ Sell Waste',
              style: TextStyle(
                fontSize: AppConstants.subtitleFontSize,
                fontWeight: FontWeight.w600,
              ),
            ),
            // Square indicator on the button when waste is selected
            if (showIndicator) ...[
              const SizedBox(width: 8),
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: const Color(0xFF284800),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
