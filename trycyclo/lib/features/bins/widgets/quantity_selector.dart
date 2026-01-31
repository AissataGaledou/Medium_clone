import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

/// Reusable quantity selector widget with increment/decrement buttons
class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback? onDecrement;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onIncrement,
    this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 198, // Fixed width as specified
      height: 39, // Fixed height as specified
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFF284800), // #284800 border color
          width: 2.0, // 2px border width
        ),
        borderRadius: BorderRadius.circular(30), // 30px border radius
      ),
      padding: const EdgeInsets.only(
        top: 6,   // Reduced padding to fit content
        right: 8,
        bottom: 6,
        left: 8,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween, // Space between elements
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Remove button
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: quantity > 0
                  ? AppConstants.primaryGreen.withOpacity(0.1)
                  : Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                Icons.remove,
                size: 14,
                color: quantity > 0
                    ? AppConstants.primaryGreen
                    : Colors.grey,
              ),
              onPressed: quantity > 0 ? onDecrement : null,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ),
          
          // Number display
          Container(
            width: 50,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                '$quantity',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          
          // Add button
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppConstants.primaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(
                Icons.add,
                size: 14,
                color: AppConstants.primaryGreen,
              ),
              onPressed: onIncrement,
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
            ),
          ),
        ],
      ),
    );
  }
}

/// Quantity selector button widget
class _QuantityButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const _QuantityButton({
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: onPressed != null
                ? AppConstants.primaryGreen.withOpacity(0.1)
                : Colors.grey[200],
            borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
          ),
          child: Icon(
            icon,
            color: onPressed != null
                ? AppConstants.primaryGreen
                : Colors.grey,
            size: 20,
          ),
        ),
      ),
    );
  }
}
