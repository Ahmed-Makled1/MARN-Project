import 'package:MARN/core/utilities/app_color.dart';
import 'package:flutter/material.dart';

class OtpFields extends StatefulWidget {
  const OtpFields({super.key});

  @override
  State<OtpFields> createState() => _OtpFieldsState();
}

class _OtpFieldsState extends State<OtpFields> {
  final List<FocusNode> focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void dispose() {
    for (var node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(
        6,
        (index) => SizedBox(
          width: 40,
          height: 70,
          child: TextField(
            focusNode: focusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            onChanged: (value) {
              if (value.isNotEmpty && index < 5) {
                FocusScope.of(context).requestFocus(focusNodes[index + 1]);
              }
            },
            decoration: InputDecoration(
              counterText: "",
              filled: true,
              fillColor: AppColors.kAccentOverlay19,
              border: OutlineInputBorder(
                gapPadding: 0,
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: AppColors.kAccentOverlay33),
              ),
              enabledBorder: OutlineInputBorder(
                gapPadding: 0,
                borderRadius: BorderRadius.circular(30),
                borderSide: BorderSide(color: AppColors.kAccentOverlay33),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
