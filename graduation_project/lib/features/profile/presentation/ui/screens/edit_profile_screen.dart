import 'dart:io';
import 'package:MARN/core/enums/gender.dart';
import 'package:MARN/core/widgets/enum_select_field.dart.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:MARN/core/enums/country.dart';
import 'package:MARN/core/enums/language.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/app_bar_widget.dart';
import 'package:MARN/core/widgets/build_loading.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/core/widgets/date_picker_field.dart';
import 'package:MARN/core/widgets/profile_image_widget.dart';
import 'package:MARN/features/profile/presentation/state_management/cubit/profile_setting_cubit.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final GlobalKey<FormState> _formKey;

  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController phoneController;
  late final TextEditingController bioController;
  File? profileImage;
  String? profileImagePath;
  Country selectedCountry = Country.unknown;
  Language selectedLanguage = Language.english;
  Gender selectedGender = Gender.unknown;
  DateTime? dateOfBirth;

  @override
  void initState() {
    super.initState();
    _formKey = GlobalKey<FormState>();
    firstNameController = TextEditingController();
    lastNameController = TextEditingController();
    phoneController = TextEditingController();
    bioController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileSettingCubit>().getProfileSettingsInfo();
    });
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    phoneController.dispose();
    bioController.dispose();
    super.dispose();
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
                context.read<ProfileSettingCubit>().editBasicProfile(
                  firstName: firstNameController.text.trim(),
                  lastName: lastNameController.text.trim(),
                  phoneNumber: phoneController.text.trim(),
                  dateOfBirth: dateOfBirth,
                  bio: bioController.text.trim(),
                  profileImage: profileImage,
                  country: selectedCountry.value,
                  language: selectedLanguage.value,
                  gender: selectedGender.value,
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
              firstNameController.text = data.firstName;
              lastNameController.text = data.lastName;
              phoneController.text = data.phoneNumber ?? "";
              dateOfBirth = DateTime.tryParse(data.dateOfBirth ?? "");
              profileImagePath = data.profileImage;
              bioController.text = data.bio ?? "";
              selectedGender = Gender.values.firstWhere(
                (e) => e.value == data.gender,
                orElse: () => Gender.unknown,
              );
              selectedCountry = Country.values.firstWhere(
                (e) => e.value == data.country,
                orElse: () => Country.unknown,
              );
              selectedLanguage = Language.values.firstWhere(
                (e) => e.value == data.language,
                orElse: () => Language.english,
              );
            }
            if (state is SettingsError) {
              buildSnackBar(
                context,
                message: state.errorMessage,
                isError: true,
              );
            }
            if (state is EditBasicProfileSuccess) {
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
                          ProfileImageWidget(
                            imagePath: profileImagePath,
                            radius: 80,
                            isEditable: true,
                            onImagePicked: (file) {
                              profileImage = file;
                              profileImagePath = file.path;
                            },
                          ),

                          const SizedBox(height: 20),

                          CustomTextFormField(
                            controller: firstNameController,
                            hintText: "First Name",
                            labelText: "First Name",
                            type: CustomTextFormFieldType.name,
                          ),

                          CustomTextFormField(
                            controller: lastNameController,
                            hintText: "Last Name",
                            labelText: "Last Name",
                            type: CustomTextFormFieldType.name,
                          ),

                          CustomTextFormField(
                            controller: phoneController,
                            hintText: "Phone",
                            labelText: "Phone",
                            type: CustomTextFormFieldType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Phone is required";
                              }
                              return null;
                            },
                          ),

                          FormField<DateTime>(
                            initialValue: dateOfBirth,
                            validator: (value) {
                              if (value == null) {
                                return "Date of Birth is required";
                              }
                              return null;
                            },
                            builder: (FormFieldState<DateTime> state) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  DatePickerField(
                                    hintText: "Date of Birth",
                                    labelText: "Date of Birth",
                                    initialValue: dateOfBirth,
                                    onDateSelected: (date) {
                                      state.didChange(date);
                                      dateOfBirth = date;
                                    },
                                  ),
                                  if (state.hasError)
                                    Padding(
                                      padding: const EdgeInsets.only(left: 16),
                                      child: Text(
                                        state.errorText!,
                                        style: const TextStyle(
                                          color: AppColors.error,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),

                          CustomTextFormField(
                            controller: bioController,
                            hintText: "Bio",
                            labelText: "Bio",
                            type: CustomTextFormFieldType.text,
                            maxLines: 4,
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField<Language>(
                            labelText: "Language",
                            items: Language.values,
                            initialValue: selectedLanguage,
                            itemLabel: (l) => l.name,
                            onChanged: (value) {
                              if (value != null) selectedLanguage = value;
                            },
                          ),

                          const SizedBox(height: 10),

                          EnumSelectField<Country>(
                            labelText: "Country",
                            items: Country.values,
                            initialValue: selectedCountry,
                            itemLabel: (c) => c.name,
                            onChanged: (value) {
                              if (value != null) selectedCountry = value;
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
