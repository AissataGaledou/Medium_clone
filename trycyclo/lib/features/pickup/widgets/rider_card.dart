import 'package:flutter/material.dart';
import '../models/rider.dart';

class RiderCard extends StatelessWidget {
  final Rider rider;
  final bool centerContent;

  const RiderCard({
    super.key,
    required this.rider,
    this.centerContent = false,
  });

  @override
  Widget build(BuildContext context) {
    if (centerContent) {
      // Centered version - use Column to stack content vertically
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Profile picture centered
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: rider.profileImageUrl != null
                ? ClipOval(
                    child: Image.network(
                      rider.profileImageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to local image if network fails
                        return Image.asset(
                          'asset/images/kamal.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.person, size: 30);
                          },
                        );
                      },
                    ),
                  )
                : ClipOval(
                    child: Image.asset(
                      'asset/images/kamal.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.person, size: 30);
                      },
                    ),
                  ),
          ),
          const SizedBox(height: 12),
          // Text info centered
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                rider.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.star, size: 16, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(
                    rider.rating.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '${rider.vehicleType} • ${rider.vehicleNumber}',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      );
    } else {
      // Default horizontal layout
      return Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
            ),
            child: rider.profileImageUrl != null
                ? ClipOval(
                    child: Image.network(
                      rider.profileImageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback to local image if network fails
                        return Image.asset(
                          'asset/images/kamal.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.person, size: 30);
                          },
                        );
                      },
                    ),
                  )
                : ClipOval(
                    child: Image.asset(
                      'asset/images/kamal.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.person, size: 30);
                      },
                    ),
                  ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rider.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(
                      rider.rating.toStringAsFixed(1),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  '${rider.vehicleType} • ${rider.vehicleNumber}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }
  }
}
