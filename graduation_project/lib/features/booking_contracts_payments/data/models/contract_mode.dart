import 'package:MARN/features/booking_contracts_payments/domain/entities/contract_entity.dart';

class CreateAndSignContractModel extends CreateAndSignContractEntity {
  CreateAndSignContractModel({required super.message, required super.id});

  factory CreateAndSignContractModel.fromJson(Map<String, dynamic> json) {
    return CreateAndSignContractModel(
      message: json['message'],
      id: json['data']['id'],
    );
  }
}
