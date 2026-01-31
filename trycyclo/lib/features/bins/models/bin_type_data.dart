import 'bin_size_option.dart';

/// Model class for bin type data
class BinTypeData {
  final String binName;
  final String mainImagePath;
  final List<BinSizeOption> sizes;
  final int initialQuantity;

  const BinTypeData({
    required this.binName,
    required this.mainImagePath,
    required this.sizes,
    this.initialQuantity = 0,
  });
}

/// Sample data for bin types
class BinTypeDataSample {
  static const List<BinTypeData> binTypes = [
    BinTypeData(
      binName: 'Wheeled Bin',
      mainImagePath: 'asset/images/largebin.png',
      sizes: [
        BinSizeOption(
          label: 'Small Size Bin',
          imagePath: 'asset/images/smallbin.png',
        ),
        BinSizeOption(
          label: 'Medium Size Bin',
          imagePath: 'asset/images/mediumbin.png',
        ),
        BinSizeOption(
          label: 'Large Size Bin',
          imagePath: 'asset/images/largebin.png',
        ),
      ],
      initialQuantity: 0,
    ),
    BinTypeData(
      binName: 'Sack',
      mainImagePath: 'asset/images/medium_sack.png',
      sizes: [

        BinSizeOption(
          label: 'Small Size Sack',
          imagePath: 'asset/images/medium_sack.png',
        ),
        BinSizeOption(
          label: 'Medium Size Sack',
          imagePath: 'asset/images/medium_sack.png',
        ),
        BinSizeOption(
          label: 'Large Size Sack',
          imagePath: 'asset/images/large_sack.png',
        ),
      ],
      initialQuantity: 0,
    ),
    BinTypeData(
      binName: 'Poly bags',
      mainImagePath: 'asset/images/multiple_waste.png',
      sizes: [
        BinSizeOption(
          label: 'Small Size P-bags',
          imagePath: 'asset/images/mini_poly.png',
        ),
        BinSizeOption(
          label: 'Medium Size P-bags',
          imagePath: 'asset/images/medium_poly.png',
        ),
      ],
      initialQuantity: 0,
    ),
  ];
}
