import 'package:MARN/core/errors/failure.dart';
import 'package:MARN/features/profile/data/data_sources/profile_service.dart';
import 'package:MARN/features/profile/data/model/profile_model.dart';
import 'package:MARN/features/profile/domain/entities/profile_entity.dart';
import 'package:MARN/features/profile/domain/repositories/profile_repo.dart';
import 'package:dartz/dartz.dart';

class ProfileRepoImpl implements ProfileRepo {
  final ProfileService profileService;

  ProfileRepoImpl({required this.profileService});

  @override
  Future<Either<Failure, ProfileEntity>> getMyProfile() async {
    try {
      ProfileModel profileModel = await profileService.getMyProfile();
      return right(profileModel);
    } catch (e) {
      return left(e as Failure);
    }
  }
}
