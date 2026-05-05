class OwnerPropertyCardEntity {
  final int id;
  final String imagePath;
  final String title;
  final String address;
  final String type;
  final int views;
  final bool isSaved;
  final int occupiedPlaces;
  final int totalPlaces;
  final num price;
  final String rentalUnit;
  final num averageRating;
  final int ratings;
  // List<OwnerPropertyContractDto> ActiveContracts
  final List activeContracts;
  OwnerPropertyCardEntity({
    required this.id,
    required this.imagePath,
    required this.title,
    required this.address,
    required this.type,
    required this.views,
    required this.isSaved,
    required this.occupiedPlaces,
    required this.totalPlaces,
    required this.price,
    required this.rentalUnit,
    required this.averageRating,
    required this.ratings,
    required this.activeContracts,
  });
}
