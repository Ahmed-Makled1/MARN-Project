import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/utilities/app_images.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/chat/data/models/chat_user_model.dart';
import 'package:MARN/features/chat/presentation/ui/screens/chat_screen.dart';
import 'package:MARN/features/property/presentation/state_management/cubit/property_cubit.dart';
import 'package:MARN/features/property/presentation/ui/widgets/amenity_box.dart';
import 'package:MARN/features/property/presentation/ui/widgets/love_button.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/property/domain/entities/property_view_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ViewPropertyDetailsScreen extends StatefulWidget {
  final PropertyViewEntity property;

  const ViewPropertyDetailsScreen({super.key, required this.property});

  @override
  State<ViewPropertyDetailsScreen> createState() =>
      _ViewPropertyDetailsScreenState();
}

class _ViewPropertyDetailsScreenState extends State<ViewPropertyDetailsScreen> {
  int _currentImageIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        context.pop(widget.property.isSaved);
      },
      child: Scaffold(
        backgroundColor: AppColors.transparent,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              _buildSliverAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeaderInfo(),
                      const SizedBox(height: 24),
                      _buildAboutSection(),
                      const SizedBox(height: 24),
                      _buildAmenitiesSection(),
                      const SizedBox(height: 24),
                      if (widget.property.ownerExtras == null)
                        _buildHostSection(),
                      const SizedBox(height: 24),
                      // _buildReviewsSection(),
                      // const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSliverAppBar() {
    final mediaPaths = widget.property.media.map((e) => e.path).toList();

    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.primarySecond,
      surfaceTintColor: AppColors.primary,
      actions: [
        IconButton(
          icon: const Icon(Icons.share_outlined, color: AppColors.textPrimary),
          onPressed: () {},
        ),
        LoveButton(
          isLiked: widget.property.isSaved,
          onPressed: () {
            context.read<PropertyCubit>().toggleSaveProperty(
              propertyId: widget.property.id,
            );
            setState(() {
              widget.property.isSaved = !widget.property.isSaved;
            });
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: mediaPaths.isNotEmpty ? mediaPaths.length : 1,
              onPageChanged: (index) {
                setState(() {
                  _currentImageIndex = index;
                });
              },
              itemBuilder: (context, index) {
                if (mediaPaths.isEmpty) {
                  return Image.asset(Assets.imagesNoImage);
                }
                final path = mediaPaths[index];
                return Image.network(path, fit: BoxFit.cover);
              },
            ),
            if (mediaPaths.length > 1)
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    mediaPaths.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: _currentImageIndex == index ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _currentImageIndex == index
                            ? AppColors.white
                            : AppColors.white.withOpacity(0.54),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
              ),
            if (mediaPaths.length > 1)
              Positioned(
                left: 16,
                top: 0,
                bottom: 0,
                child: Center(
                  child: CircleAvatar(
                    backgroundColor: AppColors.white.withOpacity(0.8),
                    radius: 16,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.chevron_left,
                        size: 20,
                        color: AppColors.textPrimary,
                      ),
                      onPressed: () {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
                  ),
                ),
              ),
            if (mediaPaths.length > 1)
              Positioned(
                right: 16,
                top: 0,
                bottom: 0,
                child: Center(
                  child: CircleAvatar(
                    backgroundColor: AppColors.white.withOpacity(0.8),
                    radius: 16,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.chevron_right,
                        size: 20,
                        color: AppColors.textPrimary,
                      ),
                      onPressed: () {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.property.title, style: AppTextStyles.titleLarge),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(
              Icons.location_on_outlined,
              size: 16,
              color: AppColors.textTertiary,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Text(
                '${widget.property.address}, ${widget.property.city}, ${widget.property.state}',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, size: 16, color: AppColors.available),
                const SizedBox(width: 4),
                Text(
                  '${widget.property.averageRating} (${widget.property.ratingsCount} reviews)',
                  style: AppTextStyles.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Text('•', style: TextStyle(color: AppColors.textHint)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                widget.property.type,
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
            const Text('•', style: TextStyle(color: AppColors.textHint)),
            Text(
              '${widget.property.bedrooms} beds • ${widget.property.bathrooms} baths • ${widget.property.squareMeters} sq ft',
              style: AppTextStyles.bodyMedium,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return CustomGeneralContainer(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About This Property', style: AppTextStyles.titleLarge),
          const SizedBox(height: 12),
          Text(widget.property.description, style: AppTextStyles.bodyLarge),
        ],
      ),
    );
  }

  Widget _buildAmenitiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Amenities', style: AppTextStyles.titleLarge),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: widget.property.amenities
              .map((amenity) => AmenityBox(label: amenity.amenity))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildHostSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Hosted By', style: AppTextStyles.titleLarge),
        CustomGeneralContainer(
          margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: ProfileImageWidget(
              imagePath: widget.property.owner.profileImage,
            ),
            title: Text(
              widget.property.owner.fullName,
              style: AppTextStyles.titleMedium,
            ),
            subtitle: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                const Icon(Icons.star, size: 14, color: Colors.blue),
                const SizedBox(width: 4),
                Text(
                  '${widget.property.owner.averageRating} rating • ${widget.property.owner.propertiesCount} properties',
                  style: AppTextStyles.bodySmall,
                ),
              ],
            ),
            trailing: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatScreen(
                      user: UserChatModel(
                        id: widget.property.owner.id.toString(),
                        userName: widget.property.owner.fullName,
                        profileImage: widget.property.owner.profileImage,
                        isOnline: false,
                        unreadCount: 0,
                        isDeleted: false,
                        lastMessage: null,
                      ),
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.chat),
            ),
          ),
        ),
      ],
    );
  }

  /*
  Widget _buildReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Reviews (${widget.property.commentsCount})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange, size: 20),
                const SizedBox(width: 4),
                Text(
                  '${widget.property.averageRating}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (widget.property.comments.isNotEmpty)
          ...widget.property.comments.take(3).map((comment) {
            return _buildReviewItem(comment);
          })
        else
          const Text('No reviews yet.', style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildReviewItem(dynamic comment) {
    String name = 'User';
    String time = 'Recent';
    num rating = 5;
    String text = 'Great place!';
    String? avatar;

    if (comment is Map) {
      name = comment['user']?['fullName'] ?? name;
      avatar = comment['user']?['profileImage'];
      text = comment['text'] ?? text;
      time = comment['createdAt'] ?? time;
    } else {
      try {
        name = comment.user.fullName;
        avatar = comment.user.profileImage;
        text = comment.text;
        time = comment.createdAt;
      } catch (_) {}
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: avatar != null ? NetworkImage(avatar) : null,
                child: avatar == null
                    ? const Icon(Icons.person, size: 20)
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: List.generate(
                        5,
                        (index) => Icon(
                          index < rating ? Icons.star : Icons.star_border,
                          size: 14,
                          color: Colors.orange,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                time,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

*/
}
