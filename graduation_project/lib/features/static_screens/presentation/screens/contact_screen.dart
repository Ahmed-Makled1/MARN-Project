import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/build_appbar.dart';
import 'package:MARN/core/widgets/build_footer.dart';
import 'package:MARN/core/widgets/build_header.dart';
import 'package:MARN/core/widgets/custom_general_button.dart';
import 'package:MARN/core/widgets/custom_general_container.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:MARN/features/static_screens/presentation/widgets/build_static_card.dart';
import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  ContactScreen({super.key});
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildAppBar(context),
              BuildHeader(
                title: "Contact Us",
                subtitle: "Get in touch with us for any inquiries or support.",
              ),
              SizedBox(height: 16),
              Wrap(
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
                  key: formKey,
                  child: Column(
                    children: [
                      CustomTextFormField(
                        labelText: "Full Name",
                        hintText: "Full Name",
                        type: CustomTextFormFieldType.name,
                      ),
                      CustomTextFormField(
                        labelText: "Email Address",
                        hintText: "Email Address",
                        type: CustomTextFormFieldType.email,
                      ),
                      CustomTextFormField(
                        labelText: "Phone Number",
                        hintText: "+201012345678",
                        type: CustomTextFormFieldType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please enter your phone number";
                          }
                          return null;
                        },
                      ),
                      CustomTextFormField(
                        labelText: "Subject",
                        hintText: "Subject",
                        type: CustomTextFormFieldType.name,
                        prefixIcon: Icons.subject,
                      ),
                      CustomTextFormField(
                        labelText: "Message",
                        hintText: "Message",
                        type: CustomTextFormFieldType.name,
                        prefixIcon: Icons.message,
                        maxLines: 10,
                        minLines: 6,
                      ),
                      SizedBox(height: 28),
                      CustomGeneralButton(
                        text: "Send Message",
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            formKey.currentState!.save();
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
              BuildFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
