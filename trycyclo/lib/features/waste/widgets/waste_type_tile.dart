import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/safe_image_asset.dart';
import '../models/waste_type.dart';

/// Reusable tile widget for displaying waste type options
class WasteTypeTile extends StatelessWidget {
  final WasteType wasteType;
  final bool isSelected;
  final VoidCallback onTap;

  const WasteTypeTile({
    super.key,
    required this.wasteType,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppConstants.smallSpacing),
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
        ),
        child: Row(
          children: [
            // Waste icon/image
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
              ),
              child: Image.asset(
                wasteType.iconPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 50,
                    height: 50,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.broken_image,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: AppConstants.defaultPadding),
            // Waste name and price
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    wasteType.name,
                    style: const TextStyle(
                      fontSize: AppConstants.bodyFontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${wasteType.pricePerKg.toStringAsFixed(0)}',
                    style: TextStyle(
                      fontSize: AppConstants.subtitleFontSize,
                      color: AppConstants.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            // Selection indicator
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? AppConstants.primaryGreen : Colors.grey[300],
                borderRadius: BorderRadius.circular(4),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: AppConstants.white,
                      size: 16,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
