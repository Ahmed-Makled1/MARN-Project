import 'package:MARN/core/enums/models/enum_item.dart';
import 'package:MARN/core/enums/models/enum_type.dart';
import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:MARN/core/widgets/custom_divider.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:MARN/core/widgets/format_price.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/app_bar_widget.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_setting_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:MARN/core/localization/locale_keys.dart';

class EditRoommatePreferencesScreen extends StatefulWidget {
  const EditRoommatePreferencesScreen({super.key});

  @override
  State<EditRoommatePreferencesScreen> createState() =>
      _EditRoommatePreferencesScreenState();
}

class _EditRoommatePreferencesScreenState
    extends State<EditRoommatePreferencesScreen> {
  late final GlobalKey<FormState> _formKey;

  bool smoking = false;
  bool pets = false;
  int noiseTolerance = 0;
  bool roommatePreferencesEnabled = false;
  int budgetRangeMin = 1000;
  int budgetRangeMax = 1000_000_000;

  EnumItem selectedEducationLevel = EnumItem.empty;
  EnumItem selectedFieldOfStudy = EnumItem.empty;
  EnumItem selectedGuestsFrequency = EnumItem.empty;
  EnumItem selectedSleepSchedule = EnumItem.empty;
  EnumItem selectedSharingLevel = EnumItem.empty;
  EnumItem selectedWorkSchedule = EnumItem.empty;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileSettingCubit>().getProfileSettingsInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      appBar: appBarWidget(
        context,
        actions: [
          IconButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                context
                    .read<ProfileSettingCubit>()
                    .editProfileRoommatePreferences(
                      roommatePreferencesEnabled: roommatePreferencesEnabled,
                      smoking: smoking,
                      pets: pets,
                      sleepSchedule: selectedSleepSchedule,
                      educationLevel: selectedEducationLevel,
                      fieldOfStudy: selectedFieldOfStudy,
                      noiseTolerance: noiseTolerance,
                      guestsFrequency: selectedGuestsFrequency,
                      workSchedule: selectedWorkSchedule,
                      sharingLevel: selectedSharingLevel,
                      budgetRangeMin: budgetRangeMin,
                      budgetRangeMax: budgetRangeMax,
                    );
              }
            },
            icon: const Icon(Icons.save_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: BlocConsumer<ProfileSettingCubit, ProfileSettingState>(
          listener: (context, state) {
            if (state is GetProfileSettingsInfoLoaded) {
              final data = state.profileSettingsEntity;
              roommatePreferencesEnabled = data.roommatePreferencesEnabled;
              budgetRangeMax = data.budgetRangeMax?.toInt() ?? 1000_000_000;
              budgetRangeMin = data.budgetRangeMin?.toInt() ?? 1000;
              smoking = data.smoking ?? false;
              pets = data.pets ?? false;
              noiseTolerance = data.noiseTolerance ?? 0;
              selectedEducationLevel = data.educationLevel ?? EnumItem.empty;
              selectedFieldOfStudy = data.fieldOfStudy ?? EnumItem.empty;
              selectedGuestsFrequency = data.guestsFrequency ?? EnumItem.empty;
              selectedSleepSchedule = data.sleepSchedule ?? EnumItem.empty;
              selectedSharingLevel = data.sharingLevel ?? EnumItem.empty;
              selectedWorkSchedule = data.workSchedule ?? EnumItem.empty;
            }
            if (state is SettingsError) {
              buildSnackBar(
                context,
                message: state.errorMessage,
                isError: true,
              );
            }
            if (state is EditProfileRoommatePreferencesSuccess) {
              buildSnackBar(context, message: state.message, isError: false);
              context.read<ProfileCubit>().getMyProfile();
            }
          },
          builder: (context, state) {
            return Stack(
              alignment: Alignment.center,
              children: [
                SingleChildScrollView(
                  child: CustomGeneralContainer(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              LocaleKeys.profileRoommateVisibilityTitle.tr(),
                              style: AppTextStyles.bodyLarge,
                            ),
                            subtitle: Text(
                              LocaleKeys.profileRoommateVisibilitySubtitle.tr(),
                              style: AppTextStyles.bodySmall,
                            ),
                            value: roommatePreferencesEnabled,
                            onChanged: (value) {
                              setState(() {
                                roommatePreferencesEnabled = value;
                              });
                            },
                          ),

                          const SizedBox(height: 10),
                          CustomDivider(text: LocaleKeys.profileRoommateBudgetRange.tr()),
                          const SizedBox(height: 10),

                          Wrap(
                            spacing: 10,
                            children: [
                              Text(
                                LocaleKeys.profileRoommateBudgetRange.tr(),
                                style: AppTextStyles.bodyLarge,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.grayLight,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  LocaleKeys.profileRoommateBudgetValue.tr(args: [
                                    formatPrice(budgetRangeMin),
                                    formatPrice(budgetRangeMax),
                                  ]),
                                  style: AppTextStyles.numberSmall,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          RangeSlider(
                            min: 0,
                            max: 1000_000_000,
                            divisions: 10_000_000,
                            values: RangeValues(
                              budgetRangeMin.toDouble().clamp(0, 1000_000_000),
                              budgetRangeMax.toDouble().clamp(0, 1000_000_000),
                            ),
                            labels: RangeLabels(
                              formatPrice(budgetRangeMin),
                              formatPrice(budgetRangeMax),
                            ),
                            onChanged: (value) {
                              setState(() {
                                budgetRangeMin = value.start.round();
                                budgetRangeMax = value.end.round();
                              });
                            },
                          ),

                          const SizedBox(height: 10),
                          CustomDivider(text: LocaleKeys.profileRoommatePreferencesLifestyle.tr()),
                          const SizedBox(height: 10),

                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LocaleKeys.profileRoommateSmokingLabel.tr(),
                                  style: AppTextStyles.bodyLarge,
                                ),
                                Icon(
                                  smoking
                                      ? Icons.smoking_rooms
                                      : Icons.smoke_free,
                                ),
                              ],
                            ),
                            subtitle: Text(
                              smoking
                                  ? LocaleKeys.profileRoommateISmoke.tr()
                                  : LocaleKeys.profileRoommateNonSmoker.tr(),
                              style: AppTextStyles.bodySmall,
                            ),
                            value: smoking,
                            onChanged: (value) {
                              setState(() {
                                smoking = value;
                              });
                            },
                          ),

                          const SizedBox(height: 10),

                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  LocaleKeys.profileRoommatePetsLabel.tr(),
                                  style: AppTextStyles.bodyLarge,
                                ),
                                Icon(pets ? Icons.pets : Icons.block),
                              ],
                            ),
                            subtitle: Text(
                              pets
                                  ? LocaleKeys.profileRoommatePetFriendly.tr()
                                  : LocaleKeys.profileRoommateNotPetFriendly.tr(),
                              style: AppTextStyles.bodySmall,
                            ),
                            value: pets,
                            onChanged: (value) {
                              setState(() {
                                pets = value;
                              });
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField(
                            labelText: LocaleKeys.profileInfoSleepSchedule.tr(),
                            enumType: EnumType.sleepSchedules,
                            initialValue: selectedSleepSchedule,
                            onChanged: (value) {
                              if (value != null) selectedSleepSchedule = value;
                            },
                          ),

                          const SizedBox(height: 10),
                          CustomDivider(text: LocaleKeys.profileRoommateEducation.tr()),
                          const SizedBox(height: 10),

                          EnumSelectField(
                            labelText: LocaleKeys.profileRoommateEducationLevel.tr(),
                            enumType: EnumType.educationLevels,
                            initialValue: selectedEducationLevel,
                            onChanged: (value) {
                              if (value != null) selectedEducationLevel = value;
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField(
                            labelText: LocaleKeys.profileRoommateFieldOfStudy.tr(),
                            enumType: EnumType.fieldsOfStudy,
                            initialValue: selectedFieldOfStudy,
                            onChanged: (value) {
                              if (value != null) selectedFieldOfStudy = value;
                            },
                          ),

                          const SizedBox(height: 10),
                          CustomDivider(text: LocaleKeys.profileRoommateSocialWork.tr()),
                          const SizedBox(height: 10),

                          Row(
                            children: [
                              Text(
                                LocaleKeys.profileRoommateNoiseTolerance.tr(),
                                style: AppTextStyles.bodyLarge,
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          Wrap(
                            spacing: 8,
                            children: List.generate(5, (index) {
                              final value = index + 1;

                              return ChoiceChip(
                                label: Text(
                                  value.toString(),
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    color: noiseTolerance == value
                                        ? Colors.white
                                        : Theme.of(
                                            context,
                                          ).colorScheme.onSurface,
                                  ),
                                ),
                                selected: noiseTolerance == value,
                                onSelected: (_) {
                                  setState(() {
                                    noiseTolerance = value;
                                  });
                                },
                              );
                            }),
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField(
                            labelText: LocaleKeys.profileRoommateGuestsFrequency.tr(),
                            enumType: EnumType.guestsFrequencies,
                            initialValue: selectedGuestsFrequency,
                            onChanged: (value) {
                              if (value != null) {
                                selectedGuestsFrequency = value;
                              }
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField(
                            labelText: LocaleKeys.profileRoommateSharingLevel.tr(),
                            enumType: EnumType.sharingLevels,
                            initialValue: selectedSharingLevel,
                            onChanged: (value) {
                              if (value != null) selectedSharingLevel = value;
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField(
                            labelText: LocaleKeys.profileRoommateWorkSchedule.tr(),
                            enumType: EnumType.workSchedules,
                            initialValue: selectedWorkSchedule,
                            onChanged: (value) {
                              if (value != null) selectedWorkSchedule = value;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                if (state is SettingsLoading) Center(child: buildLoading()),
              ],
            );
          },
        ),
      ),
    );
  }
}
