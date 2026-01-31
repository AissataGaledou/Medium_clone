import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/safe_image_asset.dart';

/// Reusable widget for displaying the main bin image
class BinMainImage extends StatelessWidget {
  final String imagePath;
  final double height;

  const BinMainImage({
    super.key,
    required this.imagePath,
    this.height = 220, // Reverted back to original size
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
      ),
      child: SafeImageAsset(
        imagePath: imagePath,
        fit: BoxFit.contain, // Maintains aspect ratio
      ),
    );
  }
}
