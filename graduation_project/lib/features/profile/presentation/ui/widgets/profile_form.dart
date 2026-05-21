import 'package:MARN/core/routes/app_routes.dart';
import 'package:MARN/core/routes/routes.dart';
import 'package:MARN/core/services/shared_preferences_helper.dart';
import 'package:MARN/core/enums/models/enum_item.dart';
import 'package:MARN/core/enums/models/enum_type.dart';
import 'package:MARN/core/enums/utils/enum_helper.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/app_bar_widget.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/profile/domain/entities/profile_entity.dart';
import 'package:MARN/features/property/presentation/ui/widgets/property_card.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/show_report_dialog.dart';
import 'package:MARN/core/widgets/status_badge_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileForm extends StatelessWidget {
  final ProfileEntity profileEntity;
  final bool isMyProfile;

  const ProfileForm({
    super.key,
    required this.profileEntity,
    required this.isMyProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: appBarWidget(
        context,
        actions:
            profileEntity.id !=
                SharedPreferencesHelper.getString(LocalStorageVariables.userId)
            ? [
                PopupMenuButton(
                  icon: const Icon(Icons.more_vert),
                  onSelected: (value) {
                    if (value == "ChatWith") {
                      context.push(
                        AppRoutes.chatScreen,
                        extra: ChatScreenArguments(userId: profileEntity.id),
                      );
                    } else if (value == "Report") {
                      showReportDialog(
                        context,
                        reportableType:
                            EnumHelper.getEnum(
                              context,
                              EnumType.reportableTypes,
                            )?.firstWhere(
                              (e) => e.name.toLowerCase() == 'user',
                              orElse: () => EnumItem(
                                id: 0,
                                name: 'user',
                                displayName: 'User',
                              ),
                            ) ??
                            EnumItem(id: 0, name: 'user', displayName: 'User'),
                        reportableTargetId: profileEntity.id,
                      );
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: "ChatWith",
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text("Chat"), Icon(Icons.chat)],
                      ),
                    ),

                    PopupMenuItem(
                      value: "Report",
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text("Report"), Icon(Icons.report)],
                      ),
                    ),
                  ],
                ),
              ]
            : [],
      ),
      body: SingleChildScrollView(
        child: CustomGeneralContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        ProfileImageWidget(
                          imagePath: profileEntity.profileImage,
                          radius: 100,
                        ),
                        if (isMyProfile)
                          Positioned(
                            bottom: 0,
                            child: StatusBadgeWidget(
                              status: profileEntity.accountStatus,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      profileEntity.fullName,
                      style: AppTextStyles.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      profileEntity.email,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                    if (profileEntity.isOwner) ...[
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text(
                            "${profileEntity.averageRating ?? 0} (${profileEntity.ratingsCount ?? 0} reviews)",
                            style: AppTextStyles.labelLarge,
                          ),
                          const SizedBox(width: 16),
                          const Icon(
                            Icons.house,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            "${profileEntity.ownedPropertiesCount ?? 0} Properties",
                            style: AppTextStyles.labelLarge,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Info
              if (profileEntity.bio != null &&
                  profileEntity.bio!.isNotEmpty) ...[
                _buildSectionTitle("About Me"),
                const SizedBox(height: 8),
                Text(profileEntity.bio!, style: AppTextStyles.bodyMedium),
                const SizedBox(height: 24),
              ],

              _buildSectionTitle("General Information"),
              const SizedBox(height: 8),
              _buildInfoRow(
                Icons.cake,
                "Date of Birth",
                profileEntity.dateOfBirth?.split('T').first ?? "N/A",
              ),
              _buildInfoRow(
                Icons.person_outline,
                "Gender",
                profileEntity.gender.displayName,
              ),
              _buildInfoRow(
                Icons.public,
                "Country",
                profileEntity.country.displayName,
              ),
              _buildInfoRow(
                Icons.calendar_today,
                "Member Since",
                profileEntity.memberSince.split('T').first,
              ),

              if (profileEntity.roommatePreferencesEnabled) ...[
                const SizedBox(height: 24),
                _buildSectionTitle("Roommate Preferences"),
                const SizedBox(height: 8),
                _buildInfoRow(
                  Icons.smoking_rooms,
                  "Smoking",
                  profileEntity.smoking == true ? "Yes" : "No",
                ),
                _buildInfoRow(
                  Icons.pets,
                  "Pets",
                  profileEntity.pets == true ? "Yes" : "No",
                ),
                _buildInfoRow(
                  Icons.nights_stay,
                  "Sleep Schedule",
                  profileEntity.sleepSchedule.displayName.isNotEmpty
                      ? profileEntity.sleepSchedule.displayName
                      : "N/A",
                ),
                _buildInfoRow(
                  Icons.school,
                  "Education Level",
                  profileEntity.educationLevel.displayName.isNotEmpty
                      ? profileEntity.educationLevel.displayName
                      : "N/A",
                ),
                _buildInfoRow(
                  Icons.book,
                  "Field of Study",
                  profileEntity.fieldOfStudy.displayName.isNotEmpty
                      ? profileEntity.fieldOfStudy.displayName
                      : "N/A",
                ),
                _buildInfoRow(
                  Icons.volume_up,
                  "Noise Tolerance",
                  profileEntity.noiseTolerance?.toString() ?? "N/A",
                ),
                _buildInfoRow(
                  Icons.people,
                  "Guests Frequency",
                  profileEntity.guestsFrequency.displayName.isNotEmpty
                      ? profileEntity.guestsFrequency.displayName
                      : "N/A",
                ),
                _buildInfoRow(
                  Icons.work,
                  "Work Schedule",
                  profileEntity.workSchedule.displayName.isNotEmpty
                      ? profileEntity.workSchedule.displayName
                      : "N/A",
                ),
                _buildInfoRow(
                  Icons.share,
                  "Sharing Level",
                  profileEntity.sharingLevel.displayName.isNotEmpty
                      ? profileEntity.sharingLevel.displayName
                      : "N/A",
                ),
                _buildInfoRow(
                  Icons.attach_money,
                  "Budget Range",
                  "${profileEntity.budgetRangeMin ?? 0} - ${profileEntity.budgetRangeMax ?? 0}",
                ),
              ],

              if (profileEntity.ownedProperties != null &&
                  profileEntity.ownedProperties!.isNotEmpty) ...[
                const SizedBox(height: 24),
                _buildSectionTitle("Properties"),
                const SizedBox(height: 16),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: profileEntity.ownedProperties!.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final property = profileEntity.ownedProperties![index];
                    return PropertyCard(property: property, index: index);
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.labelMedium.copyWith(
                    color: AppColors.grey,
                  ),
                ),
                Text(value, style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
