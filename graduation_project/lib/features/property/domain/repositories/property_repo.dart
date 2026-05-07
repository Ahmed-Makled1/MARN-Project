import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';
import 'package:dartz/dartz.dart';

abstract class PropertyRepo {
  Future<Either<Failure, String>> addProperty({
    required PropertyAddEntity property,
  });
  Future<Either<Failure, String>> becomeOwner();
}