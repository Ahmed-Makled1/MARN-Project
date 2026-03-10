import 'package:MARN/features/static_screens/data/models/expansion_model.dart';
import 'package:MARN/features/static_screens/representation/widgets/expansion_item_widget.dart';
import 'package:flutter/material.dart';

class ExpansionListItemWidget extends StatelessWidget {
  const ExpansionListItemWidget({super.key, required this.list});
  final List<ExpansionModel> list;
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      itemBuilder: (context, index) {
        return ExpansionItemWidget(
          title: list[index].title,
          result: list[index].result,
          icon: list[index].icon,
        );
      },
    );
  }
}
