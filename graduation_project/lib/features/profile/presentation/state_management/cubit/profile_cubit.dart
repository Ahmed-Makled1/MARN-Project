import 'package:MARN/features/profile/domain/entities/profile_entity.dart';
import 'package:MARN/features/profile/domain/repositories/profile_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({required this.profileRepo}) : super(ProfileInitial());

  final ProfileRepo profileRepo;

  Future<void> getMyProfile() async {
    emit(ProfileLoading());
    var result = await profileRepo.getMyProfile();
    result.fold(
      (failure) {
        emit(ProfileFailure(errorMessage: failure.errorMessage));
      },
      (profileEntity) {
        emit(ProfileSuccess(profileEntity: profileEntity));
      },
    );
  }
}
