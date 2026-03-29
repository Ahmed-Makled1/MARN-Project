import 'package:flutter/material.dart';

Future<void> buildSnackBar(
  BuildContext context, {
  required String message,
  bool isError = false,
  IconData? icon,
  Duration duration = const Duration(seconds: 2),
}) async {
  final Color bgColor = isError ? Colors.red.shade600 : Colors.green.shade600;
  final IconData snackIcon =
      icon ?? (isError ? Icons.error_outline : Icons.check_circle);

  await ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(snackIcon, color: Colors.white),
          const SizedBox(width: 8),
          Expanded(child: Text(message)),
        ],
      ),
      backgroundColor: bgColor,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(16),
      duration: duration,
      elevation: 6,
    ),
  );
}
