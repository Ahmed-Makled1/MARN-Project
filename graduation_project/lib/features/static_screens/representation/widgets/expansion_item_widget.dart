import 'package:MARN/core/utilities/app_color.dart';
import 'package:MARN/features/static_screens/data/models/expansion_model.dart';
import 'package:flutter/material.dart';

class ExpansionItemWidget extends StatelessWidget {
  const ExpansionItemWidget({super.key, required this.item});

  final ExpansionModel item;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(20);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: BoxDecoration(
        color: AppColors.kLightBrownColor,
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Material(
        color: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        borderRadius: borderRadius,
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: Colors.transparent,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 8,
            ),
            childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            iconColor: AppColors.kPrimaryColor,
            collapsedIconColor: AppColors.kPrimaryColor,
            title: _buildTitle(),
            children: [_buildAnswer()],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Row(
      children: [
        if (item.icon != null) ...[item.icon!, const SizedBox(width: 12)],
        Expanded(
          child: Text(
            item.title,
            style: TextStyle(
              color: AppColors.kPrimaryColor,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnswer() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 12),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.kSecondaryColor, width: 0.5),
        ),
      ),
      child: Text(
        item.result,
        style: TextStyle(
          color: AppColors.kSecondaryColor,
          fontSize: 14,
          height: 1.6,
        ),
      ),
    );
  }
}
