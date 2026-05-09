import 'package:MARN/core/enums/education_level.dart';
import 'package:MARN/core/enums/field_of_study.dart';
import 'package:MARN/core/enums/guests_frequency.dart';
import 'package:MARN/core/enums/sharing_level.dart';
import 'package:MARN/core/enums/sleep_schedule.dart';
import 'package:MARN/core/enums/work_schedule.dart';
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

  EducationLevel selectedEducationLevel = EducationLevel.unknown;
  FieldOfStudy selectedFieldOfStudy = FieldOfStudy.unknown;
  GuestsFrequency selectedGuestsFrequency = GuestsFrequency.unknown;
  SleepSchedule selectedSleepSchedule = SleepSchedule.unknown;
  SharingLevel selectedSharingLevel = SharingLevel.unknown;
  WorkSchedule selectedWorkSchedule = WorkSchedule.unknown;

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
                      sleepSchedule: selectedSleepSchedule.value,
                      educationLevel: selectedEducationLevel.value,
                      fieldOfStudy: selectedFieldOfStudy.value,
                      noiseTolerance: noiseTolerance,
                      guestsFrequency: selectedGuestsFrequency.value,
                      workSchedule: selectedWorkSchedule.value,
                      sharingLevel: selectedSharingLevel.value,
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
              selectedEducationLevel = EducationLevel.values.firstWhere(
                (e) => e.value == data.educationLevel,
                orElse: () => EducationLevel.unknown,
              );
              selectedFieldOfStudy = FieldOfStudy.values.firstWhere(
                (e) => e.value == data.fieldOfStudy,
                orElse: () => FieldOfStudy.unknown,
              );
              selectedGuestsFrequency = GuestsFrequency.values.firstWhere(
                (e) => e.value == data.guestsFrequency,
                orElse: () => GuestsFrequency.unknown,
              );
              selectedSleepSchedule = SleepSchedule.values.firstWhere(
                (e) => e.value == data.sleepSchedule,
                orElse: () => SleepSchedule.unknown,
              );
              selectedSharingLevel = SharingLevel.values.firstWhere(
                (e) => e.value == data.sharingLevel,
                orElse: () => SharingLevel.unknown,
              );
              selectedWorkSchedule = WorkSchedule.values.firstWhere(
                (e) => e.value == data.workSchedule,
                orElse: () => WorkSchedule.unknown,
              );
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
                              "Roommate Preferences Visibility",
                              style: AppTextStyles.bodyLarge,
                            ),
                            subtitle: Text(
                              "Enable visibility to help potential roommates find you.",
                              style: AppTextStyles.bodySmall,
                            ),
                            value: roommatePreferencesEnabled,
                            onChanged: (value) {
                              setState(() {
                                roommatePreferencesEnabled = value;
                              });
                            },
                          ),

                          SizedBox(height: 10),
                          CustomDivider(text: "Budget Range"),
                          SizedBox(height: 10),

                          Wrap(
                            spacing: 10,
                            children: [
                              Text(
                                "Budget Range",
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
                                  "${formatPrice(budgetRangeMin)} - ${formatPrice(budgetRangeMax)} EGP",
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

                          SizedBox(height: 10),
                          CustomDivider(text: "Preferences & Lifestyle"),
                          SizedBox(height: 10),

                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Smoking", style: AppTextStyles.bodyLarge),
                                Icon(
                                  smoking
                                      ? Icons.smoking_rooms
                                      : Icons.smoke_free,
                                ),
                              ],
                            ),
                            subtitle: Text(
                              smoking ? "I Smoke" : "Non-Smoker",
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
                                Text("Pets", style: AppTextStyles.bodyLarge),
                                Icon(pets ? Icons.pets : Icons.block),
                              ],
                            ),
                            subtitle: Text(
                              pets ? "I am pet friendly" : "Not pet friendly",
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

                          EnumSelectField<SleepSchedule>(
                            labelText: "Sleep Schedule",
                            items: SleepSchedule.values,
                            initialValue: selectedSleepSchedule,
                            itemLabel: (s) => s.name,
                            onChanged: (value) {
                              if (value != null) selectedSleepSchedule = value;
                            },
                          ),

                          SizedBox(height: 10),
                          CustomDivider(text: "Education"),
                          SizedBox(height: 10),

                          EnumSelectField<EducationLevel>(
                            labelText: "Education Level",
                            items: EducationLevel.values,
                            initialValue: selectedEducationLevel,
                            itemLabel: (l) => l.name,
                            onChanged: (value) {
                              if (value != null) selectedEducationLevel = value;
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField<FieldOfStudy>(
                            labelText: "Field of Study",
                            items: FieldOfStudy.values,
                            initialValue: selectedFieldOfStudy,
                            itemLabel: (f) => f.name,
                            onChanged: (value) {
                              if (value != null) selectedFieldOfStudy = value;
                            },
                          ),

                          SizedBox(height: 10),
                          CustomDivider(text: "Social & Work"),
                          SizedBox(height: 10),

                          Row(
                            children: [
                              Text(
                                "Noise Tolerance",
                                style: AppTextStyles.bodyLarge,
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          SegmentedButton<int>(
                            segments: [
                              ButtonSegment(
                                value: 0,
                                label: Text(
                                  "Low",
                                  style: AppTextStyles.bodyMedium,
                                ),
                              ),
                              ButtonSegment(
                                value: 1,
                                label: Text(
                                  "Medium",
                                  style: AppTextStyles.bodyMedium,
                                ),
                              ),
                              ButtonSegment(
                                value: 2,
                                label: Text(
                                  "High",
                                  style: AppTextStyles.bodyMedium,
                                ),
                              ),
                            ],
                            selected: <int>{noiseTolerance},
                            onSelectionChanged: (Set<int> newSelection) {
                              setState(() {
                                noiseTolerance = newSelection.first;
                              });
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField<GuestsFrequency>(
                            labelText: "Guests Frequency",
                            items: GuestsFrequency.values,
                            initialValue: selectedGuestsFrequency,
                            itemLabel: (g) => g.name,
                            onChanged: (value) {
                              if (value != null) {
                                selectedGuestsFrequency = value;
                              }
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField<SharingLevel>(
                            labelText: "Sharing Level",
                            items: SharingLevel.values,
                            initialValue: selectedSharingLevel,
                            itemLabel: (s) => s.name,
                            onChanged: (value) {
                              if (value != null) selectedSharingLevel = value;
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField<WorkSchedule>(
                            labelText: "Work Schedule",
                            items: WorkSchedule.values,
                            initialValue: selectedWorkSchedule,
                            itemLabel: (w) => w.name,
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
