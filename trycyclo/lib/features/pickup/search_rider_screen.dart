import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../bins/models/pickup_request_data.dart';
import '../waste/models/waste_type.dart';
import 'screens/pickup_tracking_screen.dart';
import 'widgets/price_display.dart';
import 'widgets/action_button.dart';
import 'widgets/rider_info_card.dart';

enum PickupStatus {
  searching,
  riderFound,
}

class SearchRiderScreen extends StatefulWidget {
  final PickupRequestData pickupRequestData;

  const SearchRiderScreen({
    super.key,
    required this.pickupRequestData,
  });

  @override
  State<SearchRiderScreen> createState() => _SearchRiderScreenState();
}

class _SearchRiderScreenState extends State<SearchRiderScreen> {
  PickupStatus _pickupStatus = PickupStatus.searching;
  double _price = 15.00;

  @override
  void initState() {
    super.initState();
    // Simulate rider found after 2 seconds for demo
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _pickupStatus = PickupStatus.riderFound;
        });
      }
    });
  }

  void _handleActionButton() {
    if (_pickupStatus == PickupStatus.riderFound) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PickupTrackingScreen(
            pickupRequestData: widget.pickupRequestData,
            price: _price,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Map placeholder
          _buildMapPlaceholder(),
          // Bottom card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _buildBottomCard(context),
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
          // Location pin with radius
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Radius circle
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue.withOpacity(0.1),
                    border: Border.all(
                      color: Colors.blue.withOpacity(0.3),
                      width: 2,
                    ),
                  ),
                ),
                // Location pin
                const Icon(
                  Icons.location_on,
                  size: 40,
                  color: Colors.red,
                ),
                // Rider avatar when found
                if (_pickupStatus == PickupStatus.riderFound)
                  Positioned(
                    top: 20,
                    right: 30,
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.delivery_dining,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomCard(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppConstants.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.borderRadius),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              _buildHeader(context),
              const SizedBox(height: AppConstants.defaultPadding),
              // Rider info card (only when rider found)
              if (_pickupStatus == PickupStatus.riderFound) ...[
                const RiderInfoCard(),
                const SizedBox(height: AppConstants.defaultPadding),
              ],
              // Pickup location
              _buildPickupLocation(context),
              const SizedBox(height: AppConstants.defaultPadding),
              // Discount info
              _buildDiscountInfo(),
              const SizedBox(height: AppConstants.defaultPadding),
              // Bin type selection
              _buildBinTypeSelection(context),
              // Waste sale section (only if waste types are selected)
              if (widget.pickupRequestData.hasWasteSale) ...[
                const SizedBox(height: AppConstants.defaultPadding),
                _buildWasteSaleSection(context),
              ],
              const SizedBox(height: AppConstants.defaultPadding),
              // Price display (always visible)
              PriceDisplay(price: _price),
              const SizedBox(height: AppConstants.defaultPadding),
              // Action button
              ActionButton(
                isEnabled: _pickupStatus == PickupStatus.riderFound,
                onPressed: _handleActionButton,
                label: _pickupStatus == PickupStatus.searching 
                    ? 'Searching for rider...' 
                    : 'Request Pickup',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _pickupStatus == PickupStatus.searching 
              ? 'Searching for a rider nearby...'
              : 'Rider found and on the way!',
          style: const TextStyle(
            fontSize: AppConstants.bodyFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          _pickupStatus == PickupStatus.searching
              ? 'Riders will be notified and the nearest available rider will be assigned to you.'
              : 'Your rider has been assigned and is ready to collect your waste.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildPickupLocation(BuildContext context) {
    return Row(
      children: [
        const Icon(
          Icons.location_on,
          color: AppConstants.primaryGreen,
          size: 20,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pickup Location',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const Text(
                'Mina Roundabout - Accra',
                style: TextStyle(
                  fontSize: AppConstants.bodyFontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDiscountInfo() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '15% Discount',
            style: TextStyle(
              fontSize: AppConstants.bodyFontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: AppConstants.primaryGreen,
              borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
            ),
            child: const Text(
              'Applied',
              style: TextStyle(
                color: AppConstants.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBinTypeSelection(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildInfoItem(
            context: context,
            icon: Icons.delete_outline,
            label: widget.pickupRequestData.selectedSizeLabel,
            value: widget.pickupRequestData.binName,
          ),
        ),
        Expanded(
          child: _buildInfoItem(
            context: context,
            icon: Icons.numbers,
            label: 'Number of bins',
            value: '${widget.pickupRequestData.quantity}',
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

  Widget _buildWasteSaleSection(BuildContext context) {
    // Calculate total waste sale amount
    double totalAmount = 0.0;
    String priceText = '';
    
    if (widget.pickupRequestData.selectedWasteTypeIds.isNotEmpty) {
      final selectedWasteTypes = WasteTypeData.wasteTypes
          .where((waste) => widget.pickupRequestData.selectedWasteTypeIds.contains(waste.id))
          .toList();
      
      if (selectedWasteTypes.isNotEmpty) {
        // Use the first selected waste type's price for display
        priceText = 'Price: GH¢${selectedWasteTypes.first.pricePerKg.toStringAsFixed(0)} per kilogram';
        // Calculate total (simplified - assuming 1kg per waste type)
        totalAmount = selectedWasteTypes.fold(0.0, (sum, waste) => sum + waste.pricePerKg);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Waste sale',
          style: TextStyle(
            fontSize: AppConstants.bodyFontSize,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'We\'ll pay you when they collect your pickup.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        // Waste item container
        Container(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
          ),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(
                    AppConstants.smallBorderRadius,
                  ),
                ),
                child: const Icon(
                  Icons.recycling,
                  size: 30,
                  color: AppConstants.primaryGreen,
                ),
              ),
              const SizedBox(width: AppConstants.defaultPadding),
              Expanded(
                child: Text(
                  priceText.isNotEmpty ? priceText : 'Price: GH¢0.00 per kilogram',
                  style: TextStyle(
                    fontSize: AppConstants.bodyFontSize,
                    fontWeight: FontWeight.w600,
                    color: AppConstants.primaryGreen,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppConstants.smallSpacing),
        // Waste sale amount
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Waste sale Amount',
              style: TextStyle(
                fontSize: AppConstants.bodyFontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              'GH¢${totalAmount.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: AppConstants.bodyFontSize,
                fontWeight: FontWeight.w600,
                color: AppConstants.primaryGreen,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
