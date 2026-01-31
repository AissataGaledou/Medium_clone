import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../waste/widgets/select_waste_type_modal.dart';
import '../../waste/models/waste_type.dart';
import '../models/bin_size_option.dart';
import '../models/pickup_request_data.dart';
import 'bin_main_image.dart';
import 'bin_size_option_item.dart';
import 'quantity_selector.dart';
import 'sell_waste_button.dart';

/// Reusable card widget for displaying bin type options
class BinTypeCard extends StatefulWidget {
  final String binName;
  final String mainImagePath;
  final List<BinSizeOption> sizes;
  final int initialQuantity;
  final PickupRequestData? initialData;
  final Function(BinTypeCardData)? onDataChanged;

  const BinTypeCard({
    super.key,
    required this.binName,
    required this.mainImagePath,
    required this.sizes,
    this.initialQuantity = 0,
    this.initialData,
    this.onDataChanged,
  });

  @override
  State<BinTypeCard> createState() => _BinTypeCardState();
}

/// Data class for bin type card state
class BinTypeCardData {
  final String binName;
  final String selectedSizeLabel;
  final int quantity;
  final List<String> selectedWasteTypeIds;

  BinTypeCardData({
    required this.binName,
    required this.selectedSizeLabel,
    required this.quantity,
    required this.selectedWasteTypeIds,
  });
}

class _BinTypeCardState extends State<BinTypeCard> {
  late int _quantity;
  int _selectedSizeIndex = -1;  // No initial selection
  List<String> _selectedWasteTypeIds = [];

  @override
  void initState() {
    super.initState();
    _quantity = widget.initialQuantity;
    
    // Restore state from initialData if available
    if (widget.initialData != null) {
      final data = widget.initialData!;
      _quantity = data.quantity;
      _selectedWasteTypeIds = List.from(data.selectedWasteTypeIds);
      
      // Find the selected size index based on the label
      if (data.selectedSizeLabel.isNotEmpty) {
        for (int i = 0; i < widget.sizes.length; i++) {
          if (widget.sizes[i].label == data.selectedSizeLabel) {
            _selectedSizeIndex = i;
            break;
          }
        }
      }
    }
  }

  void _incrementQuantity() {
    setState(() {
      _quantity++;
      _notifyDataChanged();
    });
  }

  void _decrementQuantity() {
    if (_quantity > 0) {
      setState(() {
        _quantity--;
        _notifyDataChanged();
      });
    }
  }

  void _selectSize(int index) {
    setState(() {
      _selectedSizeIndex = index;
      _notifyDataChanged();
    });
  }

  void _notifyDataChanged() {
    if (widget.onDataChanged != null && _selectedSizeIndex >= 0 && _selectedSizeIndex < widget.sizes.length) {
      final selectedSize = widget.sizes[_selectedSizeIndex];
      widget.onDataChanged!(BinTypeCardData(
        binName: widget.binName,
        selectedSizeLabel: selectedSize.label,
        quantity: _quantity,
        selectedWasteTypeIds: _selectedWasteTypeIds,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(),
            const SizedBox(height: AppConstants.defaultPadding),
            _buildImageAndSizesRow(),
            const SizedBox(height: 24), // Increased from defaultPadding for better spacing with larger image
            QuantitySelector(
              quantity: _quantity,
              onIncrement: _incrementQuantity,
              onDecrement: _decrementQuantity,
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            // Sell Waste button with indicator on the button itself
            SellWasteButton(
              isEnabled: _quantity > 0,
              onPressed: () => _handleSellWaste(context),
              showIndicator: _selectedWasteTypeIds.isNotEmpty, // Show indicator on button
            ),
            if (_selectedWasteTypeIds.isNotEmpty) ...[
              const SizedBox(height: AppConstants.defaultPadding),
              _buildSelectedWasteTypes(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      widget.binName,
      style: const TextStyle(
        fontSize: AppConstants.cardTitleFontSize,
        fontWeight: FontWeight.w600,
        color: AppConstants.primaryGreen,
      ),
    );
  }

  Widget _buildImageAndSizesRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: BinMainImage(imagePath: widget.mainImagePath),
        ),
        const SizedBox(width: AppConstants.defaultPadding),
        Expanded(
          flex: 1,
          child: _buildSizeOptions(),
        ),
      ],
    );
  }

  Widget _buildSizeOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: widget.sizes.asMap().entries.map((entry) {
        final index = entry.key;
        final size = entry.value;
        return Padding(
          padding: EdgeInsets.only(
            bottom: index < widget.sizes.length - 1
                ? 20.0  // 20px gap between size options
                : 0,
          ),
          child: BinSizeOptionItem(
            label: size.label,
            imagePath: size.imagePath,
            isSelected: index == _selectedSizeIndex,
            onTap: () => _selectSize(index),
          ),
        );
      }).toList(),
    );
  }

  Future<void> _handleSellWaste(BuildContext context) async {
    final result = await SelectWasteTypeModal.show(
      context,
      binName: widget.binName,
      initiallySelectedIds: _selectedWasteTypeIds,
    );

    if (result != null) {
      setState(() {
        _selectedWasteTypeIds = result;
        _notifyDataChanged();
      });
    }
  }

  BinTypeCardData getCurrentData() {
    final selectedSize = widget.sizes[_selectedSizeIndex];
    return BinTypeCardData(
      binName: widget.binName,
      selectedSizeLabel: selectedSize.label,
      quantity: _quantity,
      selectedWasteTypeIds: _selectedWasteTypeIds,
    );
  }

  Widget _buildSelectedWasteTypes() {
    // Get the waste type objects from IDs
    final selectedWasteTypes = _selectedWasteTypeIds.map((id) {
      return WasteTypeData.wasteTypes.firstWhere((wt) => wt.id == id);
    }).toList();

    if (selectedWasteTypes.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: selectedWasteTypes.map((wasteType) {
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
      ],
    );
  }
}
