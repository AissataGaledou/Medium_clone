import 'package:flutter/material.dart';
import '../models/pickup_status.dart';
import '../models/rider.dart';
import '../widgets/rider_info_section.dart';
import '../widgets/rider_card.dart';
import 'momo_payment_screen.dart';
import '../../bins/models/pickup_request_data.dart';

class PickupTrackingScreen extends StatefulWidget {
  final PickupRequestData pickupRequestData;
  final double price;

  const PickupTrackingScreen({
    super.key,
    required this.pickupRequestData,
    required this.price,
  });

  @override
  State<PickupTrackingScreen> createState() => _PickupTrackingScreenState();
}

class _PickupTrackingScreenState extends State<PickupTrackingScreen> {
  PickupStatus _status = PickupStatus.searching;
  Rider? _rider;
  String? _eta;

  @override
  void initState() {
    super.initState();
    // Simulate pickup flow - remove in production
    _simulatePickupFlow();
  }

  void _simulatePickupFlow() {
    // Simulate rider found after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _status = PickupStatus.riderFound;
          _rider = const Rider(
            id: '1',
            name: 'Idris Kamal',
            rating: 4.8,
            vehicleType: 'Truck',
            vehicleNumber: '12 pickups',
          );
          _eta = '4–5 mins';
        });
      }
    });

    // Simulate rider on the way after 6 seconds
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) {
        setState(() {
          _status = PickupStatus.riderOnTheWay;
        });
      }
    });

    // Simulate rider arrived after 9 seconds
    Future.delayed(const Duration(seconds: 9), () {
      if (mounted) {
        setState(() {
          _status = PickupStatus.riderIsHere;
          _eta = null;
        });
      }
    });

    // Simulate pickup completed after 12 seconds
    Future.delayed(const Duration(seconds: 12), () {
      if (mounted) {
        setState(() {
          _status = PickupStatus.pickUpCompleted;
        });
      }
    });
  }

  void _handleCall() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Calling rider...')),
    );
  }

  void _handleMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opening message...')),
    );
  }

  String _getStatusText() {
    switch (_status) {
      case PickupStatus.searching:
        return 'Searching for riders nearby...';
      case PickupStatus.riderFound:
        return 'One rider found nearby';
      case PickupStatus.riderOnTheWay:
        return 'Rider is 5mins away from you';
      case PickupStatus.riderIsHere:
        return 'Rider is here';
      case PickupStatus.pickUpCompleted:
        return 'Pickup Completed...';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildMapPlaceholder(),
          if (_status != PickupStatus.searching && _rider != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: RiderInfoSection(
                rider: _rider!,
                pickupRequestData: widget.pickupRequestData,
                price: widget.price,
                statusText: _getStatusText(),
                eta: _eta,
                showCallMessageButtons: _status == PickupStatus.riderOnTheWay || 
                                   _status == PickupStatus.riderIsHere,
                showRequestPickupButton: _status == PickupStatus.riderFound, // Show for State 2
                isPickupCompleted: _status == PickupStatus.pickUpCompleted, // Show for State 5
                onPayWithMomo: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MomoPaymentScreen(
                        amount: widget.price,
                        pickupId: 'pickup_${DateTime.now().millisecondsSinceEpoch}',
                      ),
                    ),
                  );
                },
                onCall: _handleCall,
                onMessage: _handleMessage,
              ),
            ),
          if (_status == PickupStatus.searching)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _buildSearchingBottomSheet(),
            ),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      color: Colors.grey[200],
      child: Stack(
        children: [
          // Map background
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.map,
                  size: 80,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 8),
                Text(
                  'Map View',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          
          // User location (always visible)
          Center(
            child: Image.asset(
              'asset/images/user_location.png',
              width: 40,
              height: 40,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 20,
                  ),
                );
              },
            ),
          ),
          
          // Search radius overlay (only when searching)
          if (_status == PickupStatus.searching)
            Center(
              child: Image.asset(
                'asset/images/Aria.png', // Circular radius image
                width: 200,
                height: 200,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.blue.withValues(alpha: 0.5),
                        width: 2,
                      ),
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
            ),
          
          // Rider icon (when found)
          if (_status != PickupStatus.searching && _rider != null)
            Positioned(
              top: 100,
              left: 50,
              child: Image.asset(
                'asset/images/rider_icon.png',
                width: 60,
                height: 60,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.delivery_dining,
                      color: Colors.white,
                      size: 30,
                    ),
                  );
                },
              ),
            ),
          
          // Rider overlapping user location (when arrived)
          if (_status == PickupStatus.riderIsHere && _rider != null)
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // User location (bottom layer)
                  Image.asset(
                    'asset/images/user_location.png',
                    width: 40,
                    height: 40,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                          size: 20,
                        ),
                      );
                    },
                  ),
                  // Rider icon (top layer, overlapping)
                  Positioned(
                    top: -10,
                    right: -10,
                    child: Image.asset(
                      'asset/images/rider_icon.png',
                      width: 30,
                      height: 30,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            Icons.delivery_dining,
                            color: Colors.white,
                            size: 15,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSearchingBottomSheet() {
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
              // Status text - left aligned like other states
              Text(
                _getStatusText(),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black, // Changed from blue to black
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Hold on while we find the closest available rider.',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 16),
              
              // Pickup location
              _buildPickupLocation(),
              const SizedBox(height: 16),
              
              // Discount section
              _buildDiscountSection(),
              const SizedBox(height: 16),
              
              // Show pickup details even while searching
              _buildPickupDetails(),
              const SizedBox(height: 16),
              
              // Request Pickup button (disabled)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: null, // Disabled
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFACD69D), // #ACD69D background
                    foregroundColor: const Color(0xFFFFFDFD), // #FFFDFD text
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Request Pickup',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPickupLocation() {
    return Row(
      children: [
        Image.asset(
          'asset/images/location_icons.png', // Using the location icon asset
          width: 20,
          height: 20,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Fallback to default icon if image fails to load
            return const Icon(
              Icons.location_on,
              color: Colors.green,
              size: 20,
            );
          },
        ),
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
                'Nima Roundabout - Accra',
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
                      _getBinImage(widget.pickupRequestData.binName),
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
                        widget.pickupRequestData.selectedSizeLabel,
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
                  '${widget.pickupRequestData.quantity}', // Removed "#"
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
                  'GH₵${widget.price.toStringAsFixed(2)}', // Removed "$"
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

  Widget _buildPickupCompletedBottomSheet() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Payment buttons only
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Handle cash payment
                  },
                  icon: Image.asset(
                    'asset/images/cash-hand-4.png',
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.money, size: 20);
                    },
                  ),
                  label: const Text('Pay with Cash'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF284800), // #284800 background
                    foregroundColor: const Color(0xFFFFFDFD), // #FFFDFD text
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MomoPaymentScreen(
                          amount: widget.price,
                          pickupId: 'pickup_${DateTime.now().millisecondsSinceEpoch}',
                        ),
                      ),
                    );
                  },
                  icon: Image.asset(
                    'asset/images/phone_icons.png',
                    width: 20,
                    height: 20,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.phone_android, size: 20);
                    },
                  ),
                  label: const Text('Pay with Momo'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFFFFDFD), // #FFFDFD text (changed from #284800)
                    backgroundColor: const Color(0xFF284800), // #284800 background (changed from #FFFDFD)
                    side: const BorderSide(color: Color(0xFF284800)), // #284800 border
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDiscountSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white, // White background for consistency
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