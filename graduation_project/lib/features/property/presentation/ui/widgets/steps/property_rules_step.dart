import 'package:MARN/core/theme/app_colors.dart';
import 'package:MARN/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:MARN/features/property/domain/entities/property_add_entity.dart';

class PropertyRulesStep extends StatefulWidget {
  const PropertyRulesStep({
    super.key,
    required this.formKey,
    required this.property,
  });
  final PropertyAddEntity property;
  final GlobalKey<FormState> formKey;

  @override
  State<PropertyRulesStep> createState() => _PropertyRulesStepState();
}

class _PropertyRulesStepState extends State<PropertyRulesStep> {
  List<String> rules = [];
  late TextEditingController ruleController;
  @override
  void initState() {
    super.initState();
    ruleController = TextEditingController();
    rules = widget.property.rules ?? [];
  }

  @override
  void dispose() {
    super.dispose();
    ruleController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    widget.property.rules = rules;
    return Form(
      key: widget.formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.6,
                  child: CustomTextFormField(
                    controller: ruleController,
                    labelText: "Add Rule",
                    hintText: "Enter house rule",
                    type: CustomTextFormFieldType.text,
                    minLines: 1,
                    maxLines: 3,
                  ),
                ),
                Container(
                  height: 40,
                  width: 40,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: IconButton(
                    onPressed: () {
                      if (ruleController.text.trim().isNotEmpty) {
                        rules.add(ruleController.text.trim());
                        ruleController.clear();
                        setState(() {});
                      }
                    },
                    icon: const Icon(Icons.add),
                  ),
                ),
              ],
            ),

            ListView.builder(
              shrinkWrap: true,
              itemCount: rules.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.grayLight,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Rule ${index + 1}"),
                        IconButton(
                          onPressed: () {
                            rules.removeAt(index);
                            setState(() {});
                          },
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                    subtitle: Text(rules[index]),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
