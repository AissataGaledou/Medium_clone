import 'package:flutter/material.dart';
import '../models/pickup_status.dart';
import '../models/rider.dart';
import '../../bins/models/pickup_request_data.dart';

class PickupBottomSheet extends StatelessWidget {
  final PickupStatus status;
  final Rider? rider;
  final String? eta;
  final PickupRequestData pickupRequestData;
  final double price;

  const PickupBottomSheet({
    super.key,
    required this.status,
    this.rider,
    this.eta,
    required this.pickupRequestData,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (status) {
      case PickupStatus.searching:
        return _buildSearchingContent();
      case PickupStatus.riderFound:
        return _buildRiderFoundContent();
      case PickupStatus.riderOnTheWay:
        return _buildRiderOnTheWayContent();
      case PickupStatus.riderIsHere:
        return _buildRiderArrivedContent();
      case PickupStatus.pickUpCompleted:
        return _buildPickupCompletedContent();
    }
  }

  Widget _buildSearchingContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircularProgressIndicator(),
        const SizedBox(height: 16),
        const Text(
          'Searching for a rider nearby...',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 20),
        _buildPickupDetails(),
        const SizedBox(height: 16),
        _buildDiscountInfo(),
      ],
    );
  }

  Widget _buildRiderFoundContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'One rider found nearby',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 20),
        _buildRiderInfo(),
        const SizedBox(height: 16),
        _buildPickupDetails(),
        const SizedBox(height: 16),
        _buildDiscountInfo(),
      ],
    );
  }

  Widget _buildRiderOnTheWayContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Rider is on the way',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 20),
        _buildRiderInfo(),
        const SizedBox(height: 16),
        _buildPickupDetails(),
        const SizedBox(height: 16),
        _buildDiscountInfo(),
      ],
    );
  }

  Widget _buildRiderArrivedContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Rider is here',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 20),
        _buildRiderInfo(),
        const SizedBox(height: 16),
        _buildPickupDetails(),
        const SizedBox(height: 16),
        _buildDiscountInfo(),
      ],
    );
  }

  Widget _buildPickupCompletedContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Pickup completed!',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 20),
        _buildRiderInfo(),
        const SizedBox(height: 16),
        _buildPickupDetails(),
        const SizedBox(height: 16),
        _buildPriceSection(),
      ],
    );
  }

  Widget _buildRiderInfo() {
    if (rider == null) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey[300],
            backgroundImage: const AssetImage('asset/images/kamal.jpg'),
            onBackgroundImageError: (exception, stackTrace) {
              // Fallback to icon if image fails to load
            },
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rider!.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      rider!.rating.toString(),
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${rider!.vehicleType} • ${rider!.vehicleNumber}',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPickupDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildInfoItem(
              icon: Icons.delete_outline,
              label: pickupRequestData.selectedSizeLabel,
              value: pickupRequestData.binName,
            ),
          ),
          Expanded(
            child: _buildInfoItem(
              icon: Icons.numbers,
              label: 'Number of bins',
              value: '${pickupRequestData.quantity}',
            ),
          ),
          Expanded(
            child: _buildInfoItem(
              icon: Icons.attach_money,
              label: 'Price',
              value: 'GH₵${price.toStringAsFixed(2)}',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiscountInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '15% Discount',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Applied',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSection() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.attach_money, color: Colors.green, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Price',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    Text(
                      'GH₵${price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '15% Discount',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Applied',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 20, color: Colors.green),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
