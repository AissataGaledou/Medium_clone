import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/safe_image_asset.dart';

/// Reusable widget for displaying a bin size option with selection state
class BinSizeOptionItem extends StatelessWidget {
  final String label;
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;

  const BinSizeOptionItem({
    super.key,
    required this.label,
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
  });

  // Function to get dimensions based on image type and size
  Map<String, double> _getImageDimensions() {
    // Small sizes: Much larger for better visibility
    if (imagePath.contains('small') || imagePath.contains('mini')) {
      if (imagePath.contains('poly')) {
        return {'width': 40, 'height': 40}; // Small poly bag: much larger
      } else {
        return {'width': 40, 'height': 40}; // Small bin/sack: much larger
      }
    }
    
    // Medium sizes: Much larger for better visibility
    if (imagePath.contains('medium')) {
      if (imagePath.contains('sack')) {
        return {'width': 55, 'height': 55}; // Medium sack: much larger
      } else if (imagePath.contains('poly')) {
        return {'width': 55, 'height': 55}; // Medium poly bag: much larger
      } else {
        return {'width': 55, 'height': 55}; // Medium bin: much larger
      }
    }
    
    // Large sizes: Much larger for better visibility
    if (imagePath.contains('large')) {
      if (imagePath.contains('poly')) {
        return {'width': 55, 'height': 55}; // Large poly bag: much larger
      } else if (imagePath.contains('sack')) {
        return {'width': 60, 'height': 60}; // Large sack: much larger
      } else {
        return {'width': 65, 'height': 65}; // Large bin: much larger
      }
    }
    
    // Default dimensions
    return {'width': 40, 'height': 40}; // Larger default size
  }

  // Function to wrap text properly
  String _wrapText(String text) {
    // For specific labels that need wrapping
    if (text.contains('Large Size Bin')) {
      return 'Large\nSize Bin';
    } else if (text.contains('Small Size Sack')) {
      return 'Small\nSize Sack';
    } else if (text.contains('Large Size Sack')) {
      return 'Large\nSize Sack';
    } else if (text.contains('Medium Size Bin')) {
      return 'Medium\nSize Bin';
    } else if (text.contains('Small Size Bin')) {
      return 'Small\nSize Bin';
    }
    return text; // Return as-is for other labels
  }

  @override
  Widget build(BuildContext context) {
    final dimensions = _getImageDimensions();
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110, // Increased from 95 to ensure proper text space
        height: 110, // Increased from 95 to ensure proper text space
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF9BCB7D)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(55), // Perfect circle: 110/2 = 55
          border: Border.all(
            color: isSelected
                ? AppConstants.primaryGreen
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image at the top
              SafeImageAsset(
                imagePath: imagePath,
                width: dimensions['width']!,
                height: dimensions['height']!,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 6),
              // Text below the image with better wrapping
              Expanded(
                child: Text(
                  _wrapText(label),
                  style: TextStyle(
                    fontSize: 8,
                    color: isSelected
                        ? AppConstants.primaryGreen
                        : AppConstants.black,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.visible,
                  softWrap: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
