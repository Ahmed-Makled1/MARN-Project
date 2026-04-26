import 'dart:io';

import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_loading.dart';

class IdCardImageWidget extends StatefulWidget {
  final String? imagePath;
  final double width;
  final double height;
  final String? labelText;
  final bool isEditable;
  final bool isRequired;

  final bool showError;
  final String errorText;

  final Function(File file)? onImagePicked;

  const IdCardImageWidget({
    super.key,
    required this.imagePath,
    this.width = 220,
    this.height = 140,
    this.labelText,
    this.isEditable = false,
    this.isRequired = false,
    this.showError = false,
    this.errorText = "ID card image is required",
    this.onImagePicked,
  });

  @override
  State<IdCardImageWidget> createState() => _IdCardImageWidgetState();
}

class _IdCardImageWidgetState extends State<IdCardImageWidget> {
  File? _localImage;

  bool get _hasImage =>
      _localImage != null ||
      (widget.imagePath != null && widget.imagePath!.isNotEmpty);

  Future<void> _pickImage() async {
    if (!widget.isEditable) return;

    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 75,
    );

    if (picked != null) {
      final file = File(picked.path);

      setState(() {
        _localImage = file;
      });

      widget.onImagePicked?.call(file);
    }
  }

  void _openFullImage() {
    final image = _localImage?.path ?? widget.imagePath?.toString();

    if (image == null || image.isEmpty) return;

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: InteractiveViewer(
            child: _localImage != null
                ? Image.file(_localImage!, fit: BoxFit.contain)
                : CachedNetworkImage(imageUrl: image, fit: BoxFit.contain),
          ),
        );
      },
    );
  }

  Widget _buildImage() {
    if (_localImage != null) {
      return Image.file(
        _localImage!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      );
    }

    if (widget.imagePath == null || widget.imagePath!.isEmpty) {
      return Container(
        color: AppColors.primarySoft,
        child: const Center(
          child: Icon(Icons.credit_card, size: 42, color: Colors.grey),
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: widget.imagePath!,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      placeholder: (context, url) => buildLoading(),
      errorWidget: (context, url, error) =>
          const Center(child: Icon(Icons.broken_image, color: Colors.grey)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.isRequired && widget.showError && !_hasImage;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        
        widget.labelText != null
            ? Text(widget.labelText!, style: AppTextStyles.bodyLarge)
            : const SizedBox(),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _openFullImage,
          child: Container(
            width: widget.width,
            height: widget.height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: hasError ? Colors.red : Colors.grey.shade300,
                width: hasError ? 2 : 1,
              ),
            ),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: SizedBox.expand(child: _buildImage()),
                ),

                /// Edit button
                if (widget.isEditable)
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.edit,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),

        /// Error message (زي TextFormField validation)
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 8),
            child: Text(
              widget.errorText,
              style: const TextStyle(color: Colors.red, fontSize: 12),
            ),
          ),
      ],
    );
  }
}
