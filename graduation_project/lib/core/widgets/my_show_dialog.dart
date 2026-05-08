import 'package:flutter/material.dart';

void myShowDialog(
  BuildContext context, {
  required String title,
  required String content,
  required VoidCallback onConfirm,
  required String confirmText,
}) => showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: Text(title),
    content: Text(content),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text("Cancel"),
      ),
      TextButton(
        onPressed: () {
          onConfirm();
          Navigator.pop(context);
        },
        child: Text(confirmText),
      ),
    ],
  ),
);
