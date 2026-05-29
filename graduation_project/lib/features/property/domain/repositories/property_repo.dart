import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/property/domain/entities/card/owner_property_card_entity.dart';
import 'package:MARN/features/property/domain/entities/card/viewer_property_card_entity.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';
import 'package:MARN/features/property/domain/entities/property_edit_entity.dart';
import 'package:MARN/features/property/domain/entities/property_search_parameters.dart';
import 'package:MARN/features/property/domain/entities/property_view_entity.dart';
import 'package:dartz/dartz.dart';

abstract class PropertyRepo {
  Future<Either<Failure, String>> addProperty({
    required PropertyAddEntity property,
  });
  Future<Either<Failure, String>> becomeOwner();
  Future<Either<Failure, List<OwnerPropertyCardEntity>>> getUserProperties();
  Future<Either<Failure, PropertyViewEntity>> getProperty({
    required int propertyId,
  });
  Future<Either<Failure, bool>> saveProperty({required int propertyId});
  Future<Either<Failure, List<ViewerPropertyCardEntity>>> getSavedProperties();
  Future<Either<Failure, List<ViewerPropertyCardEntity>>> searchProperties(
    PropertySearchParameters params,
  );
  Future<Either<Failure, List<ViewerPropertyCardEntity>>>
  recommendedProperties();
  Future<Either<Failure, PropertyEditEntity>> getPropertyForEdit({
    required int propertyId,
  });
  Future<Either<Failure, String>> editProperty({
    required PropertyEditEntity property,
  });
  Future<Either<Failure, Map<String, dynamic>>> togglePropertyActiveStatus({
    required int propertyId,
  });
  Future<Either<Failure, String>> deleteProperty({required int propertyId});

  Future<Either<Failure, void>> addRating({
    required int propertyId,
    required int rating,
  });
  Future<Either<Failure, void>> updateRating({
    required int propertyId,
    required int rating,
  });
  Future<Either<Failure, void>> deleteRating({required int propertyId});

  Future<Either<Failure, void>> addComment({
    required int propertyId,
    required String content,
  });
  Future<Either<Failure, void>> updateComment({
    required int propertyId,
    required int commentId,
    required String content,
  });
  Future<Either<Failure, void>> deleteComment({
    required int propertyId,
    required int commentId,
  });
}
