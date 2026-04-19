import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProfileImageWidget extends StatelessWidget {
  final String? imagePath;
  final double radius;
  final bool isDeleted;

  const ProfileImageWidget({
    super.key,
    required this.imagePath,
    this.radius = 25,
    this.isDeleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (imagePath != null &&
            imagePath!.isNotEmpty &&
            imagePath!.startsWith('http')) {
          _showImageDialog(context);
        }
      },
      child: CircleAvatar(
        radius: radius,
        backgroundColor: AppColors.primarySoft,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ClipOval(child: _buildImage()),
            if (isDeleted)
              ClipOval(
                child: Container(
                  color: Colors.black.withOpacity(0.3),
                  width: double.infinity,
                  height: double.infinity,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (imagePath == null || imagePath!.isEmpty) {
      return const Icon(Icons.person, color: AppColors.primary);
    }
    return Image.network(
      imagePath!,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,

      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return buildLoading();
      },

      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.person, color: AppColors.primary);
      },
    );
  }

  void _showImageDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: InteractiveViewer(
              child: CachedNetworkImage(
                imageUrl: imagePath!,
                fit: BoxFit.contain,
                progressIndicatorBuilder: (context, child, progress) {
                  return buildLoading();
                },
                errorWidget: (context, error, stackTrace) {
                  return const Icon(Icons.error, color: Colors.white);
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
