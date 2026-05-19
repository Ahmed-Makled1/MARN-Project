import 'package:MARN/core/services/service_locator.dart';
import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/build_snakbar.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/features/static_screens/data/support_service.dart';
import 'package:MARN/features/static_screens/presentation/widgets/build_static_card.dart';
import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneNumberController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final supportService = getIt<SupportService>();
      final response = await supportService.contactUs(
        fullName: _fullNameController.text.trim(),
        email: _emailController.text.trim(),
        phoneNumber: _phoneNumberController.text.trim(),
        subject: _subjectController.text.trim(),
        message: _messageController.text.trim(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (mounted) {
          buildSnackBar(
            context,
            message:
                response.data["message"] ??
                "Your message was sent successfully!",
            isError: false,
          );
          // Clear form fields
          _fullNameController.clear();
          _emailController.clear();
          _phoneNumberController.clear();
          _subjectController.clear();
          _messageController.clear();
        }
      } else {
        throw Exception();
      }
    } catch (e) {
      if (mounted) {
        buildSnackBar(
          context,
          message: "Failed to send message. Please try again later.",
          isError: true,
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildAppBar(context),
              const BuildHeader(
                title: "Contact Us",
                subtitle: "Get in touch with us for any inquiries or support.",
              ),
              const SizedBox(height: 16),
              const Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  BuildStaticCard(
                    title: "Phone",
                    description: "01009961729",
                    icon: Icons.phone,
                  ),
                  BuildStaticCard(
                    title: "Email",
                    description: "marn@gmail.com",
                    icon: Icons.email,
                  ),
                  BuildStaticCard(
                    title: "Location",
                    description: "Egypt, Damietta",
                    icon: Icons.location_on,
                  ),
                  BuildStaticCard(
                    title: "WhatsApp",
                    description: "01009961729",
                    icon: Icons.message,
                  ),
                ],
              ),
              CustomGeneralContainer(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextFormField(
                        controller: _fullNameController,
                        labelText: "Full Name",
                        hintText: "Full Name",
                        type: CustomTextFormFieldType.name,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your full name";
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        controller: _emailController,
                        labelText: "Email Address",
                        hintText: "Email Address",
                        type: CustomTextFormFieldType.email,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your email address";
                          }
                          final emailRegExp = RegExp(
                            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                          );
                          if (!emailRegExp.hasMatch(value.trim())) {
                            return "Please enter a valid email address";
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        controller: _phoneNumberController,
                        labelText: "Phone Number",
                        hintText: "+201012345678",
                        type: CustomTextFormFieldType.number,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your phone number";
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        controller: _subjectController,
                        labelText: "Subject",
                        hintText: "Subject",
                        type: CustomTextFormFieldType.name,
                        prefixIcon: Icons.subject,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter a subject";
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        controller: _messageController,
                        labelText: "Message",
                        hintText: "Message",
                        type: CustomTextFormFieldType.name,
                        prefixIcon: Icons.message,
                        maxLines: 10,
                        minLines: 6,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Please enter your message";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 28),
                      CustomGeneralButton(
                        text: "Send Message",
                        isLoading: _isLoading,
                        onPressed: _isLoading ? null : _submitForm,
                      ),
                    ],
                  ),
                ),
              ),
              const BuildFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
