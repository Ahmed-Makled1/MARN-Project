import 'package:MARN/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class EnumSelectField<T extends Enum> extends StatefulWidget {
  final String? labelText;
  final List<T> items;
  final T? initialValue;
  final String Function(T) itemLabel;
  final Function(T?) onChanged;

  const EnumSelectField({
    super.key,
    this.labelText,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.initialValue,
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
        if (widget.labelText != null) ...[
          Text(widget.labelText!, style: AppTextStyles.bodyLarge),
          const SizedBox(height: 8),
        ],
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: selectedValue,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded),
              hint: Text("Select", style: AppTextStyles.bodyHint),
              items: widget.items.map((item) {
                final isSelected = item == selectedValue;

                return DropdownMenuItem<T>(
                  value: item,
                  child: Text(
                    widget.itemLabel(item),
                    style: isSelected
                        ? AppTextStyles.bodyLarge
                        : AppTextStyles.bodyMedium,
                  ),
                );
              }).toList(),

              onChanged: (value) {
                setState(() => selectedValue = value);
                widget.onChanged(value);
              },
            ),
          ),
        ),
      ],
    );
  }
}
