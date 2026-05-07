import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/property/data/data_sources/property_service.dart';
import 'package:MARN/features/property/data/models/property_add_model.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';
import 'package:MARN/features/property/domain/repositories/property_repo.dart';
import 'package:dartz/dartz.dart';

class PropertyRepoImpl implements PropertyRepo {
  final PropertyService propertyService;
  PropertyRepoImpl({required this.propertyService});
  @override
  Future<Either<Failure, String>> addProperty({
    required PropertyAddEntity property,
  }) async {
    try {
      final result = await propertyService.addProperty(
        property: PropertyAddModel.fromEntity(property),
      );
      return right(result);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> becomeOwner() async {
    try {
      final result = await propertyService.becomeOwner();
      return right(result);
    } on Failure catch (e) {
      return left(e);
    } catch (e) {
      return left(ServerFailure(errorMessage: e.toString()));
    }
  }
}
