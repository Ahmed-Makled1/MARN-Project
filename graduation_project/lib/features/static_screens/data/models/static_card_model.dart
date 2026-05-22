import 'package:flutter/material.dart';

class StaticCardModel {
  final String title;
  final String description;
  final IconData icon;
  final double? height;

  const StaticCardModel({
    required this.title,
    required this.description,
    required this.icon,
    this.height,
  });
}
