import 'package:MARN/features/property/domain/entities/card/owner_property_card_entity.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';
import 'package:MARN/features/property/domain/repositories/property_repo.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'property_state.dart';

class PropertyCubit extends Cubit<PropertyState> {
  PropertyCubit({required this.propertyRepo}) : super(PropertyInitial());

  final PropertyRepo propertyRepo;

  Future<void> addProperty({required PropertyAddEntity property}) async {
    emit(PropertyLoading());

    final result = await propertyRepo.addProperty(property: property);
    result.fold(
      (failure) => emit(PropertyFailure(errorMessage: failure.errorMessage)),
      (message) => emit(PropertyAddSuccess(message: message)),
    );
  }

  Future<void> becomeOwner() async {
    emit(PropertyLoading());

    final result = await propertyRepo.becomeOwner();
    result.fold(
      (failure) => emit(PropertyFailure(errorMessage: failure.errorMessage)),
      (message) {},
    );
  }

  Future<void> getUserProperties() async {
    emit(PropertyLoading());

    final result = await propertyRepo.getUserProperties();
    result.fold(
      (failure) => emit(PropertyFailure(errorMessage: failure.errorMessage)),
      (properties) => emit(PropertyGetUserPropertiesSuccess(properties: properties)),
    );
  }
}
