import 'package:MARN/features/static_screens/data/models/about_marn_model.dart';
import 'package:MARN/features/static_screens/data/models/static_card_model.dart';
import 'package:flutter/material.dart';

const AboutMarnData aboutMarnDataEn = AboutMarnData(
  missionText:
      "At MARN, we believe everyone deserves a place they can call home. Our mission is to make the rental process enjoyable, efficient, and transparent for both property owners and tenants. Founded in 2026 as a small startup, we've grown to serve thousands across +100 cities, becoming a trusted platform for rental needs.",
  values: [
    StaticCardModel(
      title: "Transparency",
      description: "Honest communication",
      icon: Icons.visibility,
    ),
    StaticCardModel(
      title: "Trust",
      description: "Building lasting relationships",
      icon: Icons.favorite,
    ),
    StaticCardModel(
      title: "Community",
      description: "Connecting people with places",
      icon: Icons.people,
    ),
    StaticCardModel(
      title: "Innovation",
      description: "Using modern technology",
      icon: Icons.lightbulb,
    ),
  ],
  team: [
    StaticCardModel(
      title: "Mobile Developer",
      description: "Ahmed Makled",
      icon: Icons.phone_android,
      height: 200,
    ),
    StaticCardModel(
      title: "Back-End Developer",
      description: "- Fares Eldagen \n- Mazen Rabiaa",
      icon: Icons.storage,
      height: 200,
    ),
    StaticCardModel(
      title: "AI Developers",
      description: "- Abdelrahman Eissa",
      icon: Icons.smart_toy,
      height: 200,
    ),
    StaticCardModel(
      title: "Front-End Developers",
      description: "- Kaream Foda \n- Mahmoud Elshiha",
      icon: Icons.code,
      height: 200,
    ),
  ],
);
