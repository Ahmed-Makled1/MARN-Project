import 'package:MARN/features/property/data/models/property_add_model.dart';

abstract class PropertyService {
  Future<String> addProperty({required PropertyAddModel property});
  Future<String> becomeOwner();
}
