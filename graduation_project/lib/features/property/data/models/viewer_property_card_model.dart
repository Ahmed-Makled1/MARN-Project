import 'package:MARN/core/widgets/buildImage_url.dart';
import 'package:MARN/features/property/domain/entities/card/viewer_property_card_entity.dart';

class ViewerPropertyCardModel extends ViewerPropertyCardEntity {
  ViewerPropertyCardModel({
    required super.id,
    required super.imagePath,
    required super.title,
    required super.address,
    required super.bedrooms,
    required super.bathrooms,
    required super.maxOccupants,
    required super.type,
    required super.averageRating,
    required super.ratings,
    required super.price,
    required super.rentalUnit,
    required super.isSaved,
    required super.availability,
  });

  factory ViewerPropertyCardModel.fromJson(Map<String, dynamic> json) {
    return ViewerPropertyCardModel(
      id: json['id'],
      imagePath: buildImageUrl(json['imagePath'])!,
      title: json['title'],
      address: json['address'],
      bedrooms: json['bedrooms'],
      bathrooms: json['bathrooms'],
      maxOccupants: json['maxOccupants'],
      type: json['type'],
      averageRating: json['averageRating'],
      ratings: json['ratings'],
      price: json['price'],
      rentalUnit: json['rentalUnit'],
      isSaved: json['isSaved'],
      availability: json['availability'] ?? true, // TODO: change this
    );
  }
}
