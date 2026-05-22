import 'package:MARN/features/static_screens/data/models/about_marn_model.dart';
import 'package:MARN/features/static_screens/data/models/static_card_model.dart';
import 'package:flutter/material.dart';

const AboutMarnData aboutMarnDataAr = AboutMarnData(
  missionText:
      "في MARN، نؤمن بأن الجميع يستحق مكانًا يمكنهم تسميته موطنًا لهم. مهمتنا هي جعل عملية الإيجار ممتعة وفعالة وشفافة لكل من أصحاب العقارات والمستأجرين. تأسسنا في عام ٢٠٢٦ كشركة ناشئة صغيرة، ونمونا لنخدم الآلاف في أكثر من ١٠٠ مدينة، لنصبح منصة موثوقة لاحتياجات الإيجار.",
  values: [
    StaticCardModel(
      title: "الشفافية",
      description: "تواصل صادق",
      icon: Icons.visibility,
    ),
    StaticCardModel(
      title: "الثقة",
      description: "بناء علاقات دائمة",
      icon: Icons.favorite,
    ),
    StaticCardModel(
      title: "المجتمع",
      description: "ربط الناس بالأماكن",
      icon: Icons.people,
    ),
    StaticCardModel(
      title: "الابتكار",
      description: "استخدام التكنولوجيا الحديثة",
      icon: Icons.lightbulb,
    ),
  ],
  team: [
    StaticCardModel(
      title: "مطور تطبيق الهاتف",
      description: "أحمد مقلد",
      icon: Icons.phone_android,
      height: 200,
    ),
    StaticCardModel(
      title: "مطور الخلفية البرمجية",
      description: "- فارس الدجن \n- مازن ربيعة",
      icon: Icons.storage,
      height: 200,
    ),
    StaticCardModel(
      title: "مطور ذكاء اصطناعي",
      description: "- عبد الرحمن عيسى",
      icon: Icons.smart_toy,
      height: 200,
    ),
    StaticCardModel(
      title: "مطور واجهات الويب",
      description: "- كريم فودة \n- محمود الشيحة",
      icon: Icons.code,
      height: 200,
    ),
  ],
);
