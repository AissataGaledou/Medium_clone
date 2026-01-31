import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class ProfileCompletionBanner extends StatelessWidget {
  final double progress;
  final VoidCallback? onClose;
  final VoidCallback? onSetupTap;

  const ProfileCompletionBanner({
    super.key,
    this.progress = AppConstants.defaultProfileProgress,
    this.onClose,
    this.onSetupTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppConstants.completeProfileTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: AppConstants.closeIconSize),
                onPressed: onClose,
                tooltip: 'Close',
              ),
            ],
          ),
          const SizedBox(height: AppConstants.smallSpacing),
          Text(
            AppConstants.completeProfileDescription,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[300],
            color: AppConstants.primaryGreen,
            minHeight: AppConstants.progressBarHeight,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: AppConstants.smallSpacing),
          GestureDetector(
            onTap: onSetupTap,
            child: Text(
              AppConstants.setupText,
              style: TextStyle(
                color: AppConstants.primaryGreen,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: AppConstants.smallSpacing,
            ),
            decoration: BoxDecoration(
              color: AppConstants.primaryGreen,
              borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.local_offer,
                  color: AppConstants.white,
                  size: AppConstants.smallIconSize,
                ),
                const SizedBox(width: AppConstants.smallSpacing),
                Text(
                  AppConstants.discountText,
                  style: const TextStyle(
                    color: AppConstants.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
