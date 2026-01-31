class Rider {
  final String id;
  final String name;
  final double rating;
  final String vehicleType;
  final String vehicleNumber;
  final String? profileImageUrl;

  const Rider({
    required this.id,
    required this.name,
    required this.rating,
    required this.vehicleType,
    required this.vehicleNumber,
    this.profileImageUrl,
  });
}