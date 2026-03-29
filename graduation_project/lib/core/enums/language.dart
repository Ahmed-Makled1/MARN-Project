enum Language { english, arabic }

extension LanguageX on Language {
  String get value {
    switch (this) {
      case Language.english: return "English";
      case Language.arabic: return "Arabic";
    }
  }
}
