import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_loading.dart';

class IdCardImageWidget extends StatefulWidget {
  final String? imagePath;
  final double width;
  final double height;
  final bool isEditable;
  final Function(File file)? onImagePicked;

  const IdCardImageWidget({
    super.key,
    required this.imagePath,
    this.width = 200,
    this.height = 120,
    this.isEditable = false,
    this.onImagePicked,
  });

  @override
  State<IdCardImageWidget> createState() => _IdCardImageWidgetState();
}

class _IdCardImageWidgetState extends State<IdCardImageWidget> {
  File? _localImage;

  Future<void> _pickImage() async {
    if (!widget.isEditable) return;

    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (picked != null) {
      final file = File(picked.path);

      setState(() {
        _localImage = file;
      });

      widget.onImagePicked?.call(file);
    }
  }

  void _showFullImage(BuildContext context) {
    final image =
        _localImage ?? (widget.imagePath != null ? widget.imagePath! : null);

    if (image == null) return;

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: InteractiveViewer(
            child: _localImage != null
                ? Image.file(_localImage!, fit: BoxFit.contain)
                : CachedNetworkImage(
                    imageUrl: widget.imagePath!,
                    fit: BoxFit.contain,
                  ),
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
          child: Icon(Icons.credit_card, size: 40, color: Colors.grey),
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
    return GestureDetector(
      onTap: () => _showFullImage(context),
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox.expand(child: _buildImage()),
            ),

            /// Edit button
            if (widget.isEditable)
              Positioned(
                bottom: 6,
                right: 6,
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
    );
  }
}
