class PropertyCardEntity {
  final int id;
  final String imagePath;
  final String title;
  final String address;
  final int bedrooms;
  final int bathrooms;
  final int maxOccupants;
  final String type;
  final num averageRating;
  final int ratings;
  final num price;
  final String rentalUnit;
  final bool isSaved;
  PropertyCardEntity({
    required this.id,
    required this.imagePath,
    required this.title,
    required this.address,
    required this.bedrooms,
    required this.bathrooms,
    required this.maxOccupants,
    required this.type,
    required this.averageRating,
    required this.ratings,
    required this.price,
    required this.rentalUnit,
    required this.isSaved,
  });
}