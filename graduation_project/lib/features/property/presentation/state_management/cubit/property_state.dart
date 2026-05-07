part of 'property_cubit.dart';

@immutable
sealed class PropertyState {}

final class PropertyInitial extends PropertyState {}

final class PropertyLoading extends PropertyState {}

final class PropertyFailure extends PropertyState {
  final String errorMessage;
  PropertyFailure({required this.errorMessage});
}

final class PropertyAddSuccess extends PropertyState {
  final String message;
  PropertyAddSuccess({required this.message});
}

final class PropertyGetUserPropertiesSuccess extends PropertyState {
  final List<OwnerPropertyCardEntity> properties;
  PropertyGetUserPropertiesSuccess({required this.properties});
}