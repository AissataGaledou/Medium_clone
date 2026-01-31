import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/app_bar_with_subtitle.dart';
import '../../core/widgets/fixed_bottom_button.dart';
import '../pickup/screens/pickup_tracking_screen.dart';
import 'models/bin_type_data.dart';
import 'models/pickup_request_data.dart';
import 'widgets/bin_type_card.dart';

class SelectBinTypeScreen extends StatefulWidget {
  const SelectBinTypeScreen({super.key});

  @override
  State<SelectBinTypeScreen> createState() => _SelectBinTypeScreenState();
}

class _SelectBinTypeScreenState extends State<SelectBinTypeScreen> {
  final Map<String, GlobalKey<State<BinTypeCard>>> _cardKeys = {};
  final Map<String, PickupRequestData> _binDataMap = {};
  String? _selectedBinType; // Track selected bin type

  @override
  void initState() {
    super.initState();
    // Initialize keys for all bin types to prevent recreation
    for (final binType in BinTypeDataSample.binTypes) {
      _cardKeys[binType.binName] = GlobalKey<State<BinTypeCard>>();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWithSubtitle(
        title: 'Select Bin Type',
        subtitle: 'Pick the bin you want us to collect.',
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Stack(
        children: [
          // Use a Column instead of ListView to prevent recreation
          SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              children: BinTypeDataSample.binTypes.asMap().entries.map((entry) {
                final index = entry.key;
                final binType = entry.value;
                
                // Disable card if another bin type is already selected
                bool isDisabled = _selectedBinType != null && _selectedBinType != binType.binName;
                
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index < BinTypeDataSample.binTypes.length - 1
                          ? AppConstants.defaultPadding
                          : 100,
                  ),
                  child: Opacity(
                    opacity: isDisabled ? 0.5 : 1.0,
                    child: IgnorePointer(
                      ignoring: isDisabled,
                      child: BinTypeCard(
                        key: _cardKeys[binType.binName],
                        binName: binType.binName,
                        mainImagePath: binType.mainImagePath,
                        sizes: binType.sizes,
                        initialQuantity: binType.initialQuantity,
                        // Pass existing data to preserve state
                        initialData: _binDataMap[binType.binName],
                        onDataChanged: (data) {
                          // Check if this bin has any selection (size selected or quantity > 0)
                          bool hasSelection = data.selectedSizeLabel.isNotEmpty || data.quantity > 0;
                          
                          if (hasSelection) {
                            setState(() {
                              // Clear other bin types when this one is selected
                              if (_selectedBinType != null && _selectedBinType != binType.binName) {
                                _binDataMap.remove(_selectedBinType);
                              }
                              _selectedBinType = binType.binName;
                            });
                          } else {
                            setState(() {
                              // Clear selection if this bin has no data
                              if (_selectedBinType == binType.binName) {
                                _selectedBinType = null;
                              }
                            });
                          }
                          
                          _binDataMap[data.binName] = PickupRequestData(
                            binName: data.binName,
                            selectedSizeLabel: data.selectedSizeLabel,
                            quantity: data.quantity,
                            selectedWasteTypeIds: data.selectedWasteTypeIds,
                          );
                        },
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          FixedBottomButton(
            label: 'Continue',
            onPressed: _handleContinue,
          ),
        ],
      ),
    );
  }

  void _handleContinue() {
  final validRequests = _binDataMap.values.where((data) => data.quantity > 0).toList();

  if (validRequests.isNotEmpty) {
    // For now, take the first one (or modify logic to allow multiple later)
    final requestData = validRequests.first;
    final price = _calculatePrice(requestData);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PickupTrackingScreen(
          pickupRequestData: requestData,
          price: price,
        ),
      ),
    );
  } else {
    // Optional: show a message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Please select at least one bin with quantity greater than 0')),
    );
  }
}

double _calculatePrice(PickupRequestData requestData) {
  // Simple pricing logic - can be made more complex
  double basePrice = 15.0; // Base price per bin
  
  // Adjust based on bin size and multiply by quantity
  switch (requestData.selectedSizeLabel.toLowerCase()) {
    case 'small':
      return basePrice * 0.8 * requestData.quantity;
    case 'medium':
      return basePrice * requestData.quantity;
    case 'large':
      return basePrice * 1.2 * requestData.quantity;
    default:
      return basePrice * requestData.quantity;
  }
}
}

