import 'package:MARN/features/property/domain/entities/card/base_property_card.dart';

class PropertyCardEntity implements BasePropertyCard {
  @override
  final int id;
  @override
  final String imagePath;
  @override
  final String title;
  @override
  final String address;
  @override
  final String type;
  @override
  final num price;
  @override
  final String rentalUnit;
  @override
  final num averageRating;
  @override
  final int ratings;
  @override
  final bool isSaved;

  final int bedrooms;
  final int bathrooms;
  final int maxOccupants;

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
