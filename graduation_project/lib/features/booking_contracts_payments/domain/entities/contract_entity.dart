import 'package:MARN/core/enums/all_enums.dart';

abstract class CreateAndSignContractEntity {
  String message;
  int id;

  CreateAndSignContractEntity({required this.message, required this.id});
}

abstract class ContractDetailsEntity {
  final ContractStatus contractStatus;
  final int contractId;
  final String duration;
  final DateTime startDate;
  final DateTime endDate;
  final num totalContractValue;
  final ContractPropertyInfoEntity propertyInfo;
  final ContractUserInfoEntity ownerInfo;
  final ContractUserInfoEntity renterInfo;

  ContractDetailsEntity({
    required this.contractStatus,
    required this.contractId,
    required this.duration,
    required this.startDate,
    required this.endDate,
    required this.totalContractValue,
    required this.propertyInfo,
    required this.ownerInfo,
    required this.renterInfo,
  });
}

abstract class ContractPropertyInfoEntity {
  final int id;
  final String name;
  final String streetAddress;
  final String city;
  final String state;
  final String rentalDuration;
  final num price;

  ContractPropertyInfoEntity({
    required this.id,
    required this.name,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.rentalDuration,
    required this.price,
  });
}

abstract class ContractUserInfoEntity {
  final String id;
  final String? profileImage;
  final String fullName;
  final String email;

  ContractUserInfoEntity({
    required this.id,
    this.profileImage,
    required this.fullName,
    required this.email,
  });
}

abstract class ContractProofVerificationEntity {
  final bool match;
  final String message;
  final ContractStatus status;
  final String anchoringStatus;
  final DateTime anchoredAt;

  ContractProofVerificationEntity({
    required this.match,
    required this.message,
    required this.status,
    required this.anchoringStatus,
    required this.anchoredAt,
  });
}
