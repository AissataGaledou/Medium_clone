/// Model class for waste type options
class WasteType {
  final String id;
  final String name;
  final String imagePath;
  final double pricePerKg;
  final String iconPath;

  const WasteType({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.pricePerKg,
    required this.iconPath,
  });
}

/// Sample waste types data
class WasteTypeData {
  static const List<WasteType> wasteTypes = [
    WasteType(
      id: 'plastic_bottles',
      name: 'Plastic Bottles',
      imagePath: 'asset/images/bottles.png',
      pricePerKg: 25.0,
      iconPath: 'asset/images/bottles.png',
    ),
    WasteType(
      id: 'water_sachets',
      name: 'Water Sachets',
      imagePath: 'asset/images/sachet.png',
      pricePerKg: 15.0,
      iconPath: 'asset/images/sachet.png',
    ),
    WasteType(
      id: 'metals',
      name: 'Metals',
      imagePath: 'asset/images/metal.png',
      pricePerKg: 35.0,
      iconPath: 'asset/images/metal.png',
    ),
  ];
}
