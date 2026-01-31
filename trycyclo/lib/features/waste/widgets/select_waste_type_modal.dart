import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../models/waste_type.dart';
import 'waste_type_tile.dart';

/// Modal bottom sheet for selecting waste types to sell
class SelectWasteTypeModal extends StatefulWidget {
  final String binName;
  final List<String>? initiallySelectedIds;

  const SelectWasteTypeModal({
    super.key,
    required this.binName,
    this.initiallySelectedIds,
  });

  @override
  State<SelectWasteTypeModal> createState() => _SelectWasteTypeModalState();

  /// Show the modal and return selected waste type IDs
  static Future<List<String>?> show(
    BuildContext context, {
    required String binName,
    List<String>? initiallySelectedIds,
  }) async {
    return showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SelectWasteTypeModal(
        binName: binName,
        initiallySelectedIds: initiallySelectedIds,
      ),
    );
  }
}

class _SelectWasteTypeModalState extends State<SelectWasteTypeModal> {
  late Set<String> _selectedIds;

  @override
  void initState() {
    super.initState();
    _selectedIds = widget.initiallySelectedIds?.toSet() ?? {};
  }

  void _toggleSelection(String id) {
    setState(() {
      if (_selectedIds.contains(id)) {
        _selectedIds.remove(id);
      } else {
        _selectedIds.add(id);
      }
    });
  }

  void _handleConfirm() {
    Navigator.pop(context, _selectedIds.toList());
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppConstants.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.borderRadius),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Select Waste Types to Sell',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            // Description
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.defaultPadding,
              ),
              child: Text(
                'Choose what segregated waste you want to sell from your ${widget.binName}:',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            // Waste types list
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.defaultPadding,
                ),
                itemCount: WasteTypeData.wasteTypes.length,
                itemBuilder: (context, index) {
                  final wasteType = WasteTypeData.wasteTypes[index];
                  return WasteTypeTile(
                    wasteType: wasteType,
                    isSelected: _selectedIds.contains(wasteType.id),
                    onTap: () => _toggleSelection(wasteType.id),
                  );
                },
              ),
            ),
            const SizedBox(height: AppConstants.defaultPadding),
            // Confirm button
            Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleConfirm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryGreen,
                    foregroundColor: AppConstants.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius,
                      ),
                    ),
                    elevation: 2,
                  ),
                  child: const Text(
                    'Confirm',
                    style: TextStyle(
                      fontSize: AppConstants.bodyFontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
