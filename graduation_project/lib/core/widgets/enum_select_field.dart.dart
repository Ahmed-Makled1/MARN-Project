import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EnumSelectField<T extends Enum> extends StatefulWidget {
  final String? labelText;
  final List<T> items;
  final T? initialValue;
  final String Function(T) itemLabel;
  final Function(T?) onChanged;
  final TextStyle? labelTextStyle;

  const EnumSelectField({
    super.key,
    this.labelText,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.initialValue,
    this.labelTextStyle,
  });

  @override
  State<EnumSelectField<T>> createState() => _EnumSelectFieldState<T>();
}

class _EnumSelectFieldState<T extends Enum> extends State<EnumSelectField<T>> {
  T? selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue;
  }

  @override
  void didUpdateWidget(covariant EnumSelectField<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.initialValue != oldWidget.initialValue) {
      selectedValue = widget.initialValue;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null)
          Text(widget.labelText!, style: AppTextStyles.bodyLarge),

        const SizedBox(height: 8),

        DropdownButtonFormField<T>(
          value: selectedValue,
          decoration: const InputDecoration(border: OutlineInputBorder()),
          items: widget.items.map((item) {
            return DropdownMenuItem<T>(
              value: item,
              child: Text(widget.itemLabel(item)),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => selectedValue = value);
            widget.onChanged(value);
          },
        ),
      ],
    );
  }
}
