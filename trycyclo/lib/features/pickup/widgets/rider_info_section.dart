import 'package:flutter/material.dart';
import '../models/rider.dart';
import '../../bins/models/pickup_request_data.dart';
import '../../waste/models/waste_type.dart';

class RiderInfoSection extends StatelessWidget {
  final Rider rider;
  final PickupRequestData pickupRequestData;
  final double price;
  final String statusText;
  final String? eta;
  final bool showCallMessageButtons;
  final VoidCallback? onCall;
  final VoidCallback? onMessage;
  final bool showRequestPickupButton; // New parameter for State 2
  final bool isPickupCompleted; // New parameter to hide pickup details
  final VoidCallback? onPayWithMomo; // Callback for momo payment navigation

  const RiderInfoSection({
    super.key,
    required this.rider,
    required this.pickupRequestData,
    required this.price,
    required this.statusText,
    this.eta,
    this.showCallMessageButtons = false,
    this.onCall,
    this.onMessage,
    this.showRequestPickupButton = false, // Default to false
    this.isPickupCompleted = false, // Default to false
    this.onPayWithMomo, // Momo payment callback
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Status text
              Text(
                statusText,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black, // Consistent black color across all states
                ),
              ),
              const SizedBox(height: 16),
              
              // Rider profile card
              _buildRiderCard(),
              const SizedBox(height: 16),
              
              // Pickup location
              _buildPickupLocation(),
              const SizedBox(height: 16),
              
              // Pickup details (only if not pickup completed)
              if (!isPickupCompleted) ...[
                _buildPickupDetails(),
                const SizedBox(height: 16),
              ],
              
              // Waste sale section (only if waste types are selected and not pickup completed)
              if (pickupRequestData.hasWasteSale && !isPickupCompleted) ...[
                _buildWasteSaleSection(),
                const SizedBox(height: 16),
              ],
              
              // Discount badge (only if not pickup completed)
              if (!isPickupCompleted) ...[
                _buildDiscountInfo(),
              ],
              if (showRequestPickupButton) ...[
                const SizedBox(height: 16),
                _buildRequestPickupButton(),
              ],
              if (showCallMessageButtons) ...[
                const SizedBox(height: 16),
                _buildActionButtons(),
              ],
              
              // Payment buttons (only for pickup completed)
              if (isPickupCompleted) ...[
                const SizedBox(height: 16),
                _buildPaymentButtons(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRiderCard() {
    return Column(
      children: [
        // Custom avatar (centered)
        Center(
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[300],
            ),
            child: ClipOval(
              child: Image.asset(
                'asset/images/kamal.jpg',
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.person, size: 25, color: Colors.grey);
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        
        // Rider name (centered)
        Center(
          child: Text(
            rider.name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 8),
        
        // Horizontal info row with separators (centered)
        Center(
          child: Row(
            mainAxisSize: MainAxisSize.min, // Center the row
            children: [
              // Rating
              Text(
                '${rider.rating} (${rider.vehicleNumber})',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              // Separator
              Container(
                width: 1,
                height: 12,
                color: Colors.grey[400],
                margin: const EdgeInsets.symmetric(horizontal: 8),
              ),
              // Price with icon
              Row(
                children: [
                  Image.asset(
                    'asset/images/rounded_icon.png',
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.attach_money,
                        size: 16,
                        color: Colors.grey,
                      );
                    },
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'GH₵${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              // Separator
              Container(
                width: 1,
                height: 12,
                color: Colors.grey[400],
                margin: const EdgeInsets.symmetric(horizontal: 8),
              ),
              // Time with icon
              Row(
                children: [
                  Image.asset(
                    'asset/images/time_icon.png',
                    width: 16,
                    height: 16,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.access_time,
                        size: 16,
                        color: Colors.grey,
                      );
                    },
                  ),
                  const SizedBox(width: 4),
                  Text(
                    eta ?? '4-5Mins',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPickupLocation() {
    return Row(
      children: [
        const Icon(Icons.location_on, color: Colors.green, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pickup Location',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const Text(
                'Mina Roundabout - Accra',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPickupDetails() {
    return Row(
      children: [
        // Bin-type card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFACD69D), // #ACD69D background
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bin-type:',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF797879), // #797879 text color
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    // Bin type image
                    Image.asset(
                      _getBinImage(pickupRequestData.binName),
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(Icons.delete_outline, size: 20, color: Color(0xFF284800));
                      },
                    ),
                    const SizedBox(width: 4),
                    // Bin type name
                    Expanded(
                      child: Text(
                        pickupRequestData.selectedSizeLabel,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF284800), // #284800 text color
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        
        // Number of bins card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFACD69D), // #ACD69D background
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Number of bins',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF797879), // #797879 text color
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${pickupRequestData.quantity}', // Removed "#"
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF284800), // #284800 text color
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        
        // Price card
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFACD69D), // #ACD69D background
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Price',
                  style: TextStyle(
                    fontSize: 12,
                    color: const Color(0xFF797879), // #797879 text color
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'GH₵${price.toStringAsFixed(2)}', // Removed "$"
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF284800), // #284800 text color
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Helper method to get bin image based on bin name
  String _getBinImage(String binName) {
    switch (binName) {
      case 'Wheeled Bin':
        return 'asset/images/largebin.png';
      case 'Sack':
        return 'asset/images/large_sack.png';
      case 'Poly bags':
        return 'asset/images/multiple_waste.png';
      default:
        return 'asset/images/largebin.png'; // Default fallback
    }
  }

  Widget _buildDiscountInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, // White background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFC9C1B9)), // #C9C1B9 border
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(
                'asset/images/ticket-discount.png', // Custom discount icon
                width: 20,
                height: 20,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // Fallback to default icon if image fails to load
                  return const Icon(
                    Icons.local_offer,
                    color: Color(0xFFB0A9A2),
                    size: 20,
                  );
                },
              ),
              const SizedBox(width: 8),
              const Text(
                '15% Discount',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFB0A9A2), // Updated text color
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFACD69D), // Updated background color
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Applied',
              style: TextStyle(
                color: Color(0xFF284800), // Updated text color
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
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
          style: TextStyle(fontSize: 12, color: Colors.grey),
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

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onCall,
            icon: Image.asset(
              'asset/images/call_icons.png',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.phone, size: 20);
              },
            ),
            label: const Text('Call Rider'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF284800), // #284800 background
              foregroundColor: const Color(0xFFFFFDFD), // #FFFDFD text
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onMessage,
            icon: Image.asset(
              'asset/images/sms_icon.png',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.message, size: 20);
              },
            ),
            label: const Text('Message'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF284800), // #284800 text
              backgroundColor: const Color(0xFFFFFDFD), // #FFFDFD background
              side: const BorderSide(color: Color(0xFF284800)), // #284800 border
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWasteSaleSection() {
    // Calculate total waste sale amount
    double totalAmount = 0.0;
    String priceText = '';
    
    if (pickupRequestData.selectedWasteTypeIds.isNotEmpty) {
      final selectedWasteTypes = WasteTypeData.wasteTypes
          .where((waste) => pickupRequestData.selectedWasteTypeIds.contains(waste.id))
          .toList();
      
      if (selectedWasteTypes.isNotEmpty) {
        // Use the first selected waste type's price for display
        priceText = 'GH¢${selectedWasteTypes.first.pricePerKg.toStringAsFixed(0)} per kilogram';
        // Calculate total (simplified - assuming 1kg per waste type)
        totalAmount = selectedWasteTypes.fold(0.0, (sum, waste) => sum + waste.pricePerKg);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Waste to Sell',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.green,
          ),
        ),
        const SizedBox(height: 8),
        // Waste types display
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: pickupRequestData.selectedWasteTypeIds.map((id) {
            final wasteType = WasteTypeData.wasteTypes.firstWhere((wt) => wt.id == id);
            return Image.asset(
              wasteType.iconPath,
              width: 64,
              height: 64,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 64,
                  height: 64,
                  color: Colors.grey[300],
                  child: const Icon(
                    Icons.broken_image,
                    size: 32,
                    color: Colors.grey,
                  ),
                );
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        // Waste sale amount
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Waste Sale Amount',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'GH¢${totalAmount.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRequestPickupButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          // Handle request pickup
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF284800), // #284800 background
          foregroundColor: const Color(0xFFFFFDFD), // #FFFDFD text
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Text(
          'Request Pickup – GH₵ ${price.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentButtons() {
    return Column(
      children: [
        // Pay with Cash (outlined button with pressed state)
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              // Handle cash payment
            },
            icon: Image.asset(
              'asset/images/cash-hand-4.png',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.money, size: 20, color: Color(0xFF284800));
              },
            ),
            label: const Text('Pay with Cash'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFFFFDFD), // #FFFDFD text (changed from #284800)
              backgroundColor: const Color(0xFF284800), // #284800 background (changed from #FFFDFD)
              side: const BorderSide(color: Color(0xFF284800)), // #284800 border
              padding: const EdgeInsets.symmetric(vertical: 16),
            ).copyWith(
              overlayColor: WidgetStateProperty.resolveWith<Color?>(
                (Set<WidgetState> states) {
                  if (states.contains(WidgetState.pressed)) {
                    return const Color(0xFF284800).withOpacity(0.1); // Light overlay when pressed
                  }
                  return null;
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        
        // Pay with Momo (outlined button with pressed state and navigation)
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: onPayWithMomo, // Use the callback
            icon: Image.asset(
              'asset/images/phone_icons.png',
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.phone_android, size: 20, color: Color(0xFF284800));
              },
            ),
            label: const Text('Pay with Momo'),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFFFFDFD), // #FFFDFD text (changed from #284800)
              backgroundColor: const Color(0xFF284800), // #284800 background (changed from #FFFDFD)
              side: const BorderSide(color: Color(0xFF284800)), // #284800 border
              padding: const EdgeInsets.symmetric(vertical: 16),
            ).copyWith(
              overlayColor: WidgetStateProperty.resolveWith<Color?>(
                (Set<WidgetState> states) {
                  if (states.contains(WidgetState.pressed)) {
                    return const Color(0xFF284800).withOpacity(0.1); // Light overlay when pressed
                  }
                  return null;
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
