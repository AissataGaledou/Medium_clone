import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class ActionButton extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback onPressed;
  final String label;

  const ActionButton({
    super.key,
    required this.isEnabled,
    required this.onPressed,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isEnabled ? AppConstants.primaryGreen : Colors.grey,
          foregroundColor: AppConstants.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              AppConstants.borderRadius,
            ),
          ),
          elevation: isEnabled ? 2 : 0,
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: AppConstants.bodyFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
