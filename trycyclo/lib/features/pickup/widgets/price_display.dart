import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class PriceDisplay extends StatelessWidget {
  final double price;

  const PriceDisplay({
    super.key,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildInfoItem(
            context: context,
            icon: Icons.attach_money,
            label: 'Price',
            value: 'GH¢${price.toStringAsFixed(2)}',
          ),
        ),
      ],
    );
  }

  Widget _buildInfoItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppConstants.primaryGreen,
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppConstants.subtitleFontSize,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
