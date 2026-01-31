/// Model for pickup request data passed to SearchRiderScreen
class PickupRequestData {
  final String binName;
  final String selectedSizeLabel;
  final int quantity;
  final List<String> selectedWasteTypeIds;

  const PickupRequestData({
    required this.binName,
    required this.selectedSizeLabel,
    required this.quantity,
    required this.selectedWasteTypeIds,
  });

  bool get hasWasteSale => selectedWasteTypeIds.isNotEmpty;
}
