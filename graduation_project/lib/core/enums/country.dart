enum Country {
  unknown,
  egypt,
  saudiArabia,
  unitedArabEmirates,
  qatar,
  kuwait,
  bahrain,
  oman,
  jordan,
  lebanon,
}

extension CountryX on Country {
  String get value {
    switch (this) {
      case Country.unknown: return "Unknown";
      case Country.egypt: return "Egypt";
      case Country.saudiArabia: return "SaudiArabia";
      case Country.unitedArabEmirates: return "UnitedArabEmirates";
      case Country.qatar: return "Qatar";
      case Country.kuwait: return "Kuwait";
      case Country.bahrain: return "Bahrain";
      case Country.oman: return "Oman";
      case Country.jordan: return "Jordan";
      case Country.lebanon: return "Lebanon";
    }
  }
}
