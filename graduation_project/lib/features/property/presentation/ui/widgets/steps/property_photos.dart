import 'dart:io';
import 'package:MARN/core/widgets/image_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';

class PropertyPhotosStep extends StatefulWidget {
  const PropertyPhotosStep({
    super.key,
    required this.formKey,
    required this.property,
  });
  final PropertyAddEntity property;
  final GlobalKey<FormState> formKey;

  @override
  State<PropertyPhotosStep> createState() => _PropertyPhotosStepState();
}

class _PropertyPhotosStepState extends State<PropertyPhotosStep> {
  bool showErrorPrimaryImage = true;
  List<File> mediaFiles = [];

  @override
  void initState() {
    super.initState();
    mediaFiles = widget.property.mediaFiles ?? [];
  }

  @override
  Widget build(BuildContext context) {
    widget.property.mediaFiles = mediaFiles;
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            FormField<File>(
              initialValue: widget.property.primaryImage,
              validator: (value) {
                if (value == null) return "Primary Image is required";
                return null;
              },
              builder: (state) {
                return ImageCardWidget(
                  imagePath: widget.property.primaryImage?.path,
                  labelText: "Primary Image",
                  width: 300,
                  height: 175,
                  isEditable: true,
                  isRequired: true,
                  showError: state.hasError,
                  errorText: state.errorText ?? "",
                  onImagePicked: (file) {
                    widget.property.primaryImage = file;
                    state.didChange(file);
                    setState(() {});
                  },
                );
              },
            ),
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ...mediaFiles.map((file) {
                  return ImageCardWidget(
                    imagePath: file.path,
                    width: 120,
                    height: 120,
                    isDeleteButton: true,
                    onDelete: () {
                      mediaFiles.remove(file);
                      setState(() {});
                    },
                  );
                }).toList(),
                if (mediaFiles.length < 8)
                  ImageCardWidget(
                    width: 120,
                    height: 120,
                    isAddButton: true,
                    onImagePicked: (file) {
                      mediaFiles.add(file);
                      setState(() {});
                    },
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
