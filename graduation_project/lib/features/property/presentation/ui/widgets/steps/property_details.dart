import 'package:MARN/features/property/domain/entities/property_add_edit_entity.dart';
import 'package:flutter/material.dart';

class PropertyDetailsStep extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final PropertyAddEditEntity property;

  const PropertyDetailsStep({
    super.key,
    required this.formKey,
    required this.property,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            TextFormField(
              initialValue: property.title,
              decoration: const InputDecoration(labelText: "Title"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Title is required";
                }
                return null;
              },
              onChanged: (value) => property.title = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
            TextFormField(
              initialValue: property.description,
              decoration: const InputDecoration(labelText: "Description"),
              onChanged: (value) => property.description = value,
            ),
          ],
        ),
      ),
    );
  }
}
