enum City {
  cairo,
  giza,
  alexandria,
  newCairo,
  sixthOfOctober,
  shubra,
  portSaid,
  suez,
  luxor,
  aswan,
  mansoura,
  tanta,
  ismailia,
  faiyum,
  zagazig,
  damietta,
  asyut,
  minya,
  beniSuef,
  sohag,
  hurghada,
  sharmElSheikh,
  obour,
  helwan,
  nasr,
  maadi,
  heliopolis,
  dokki,
  mohandessin,
  newAdministrativeCapital,
  elShorouk,
  borgElArab,
  badr,
  tenthOfRamadan,
  rehab,
  tagamoa,
  sadat,
  benha,
  kafrElSheikh,
  qena,
  marsaAlam,
}

extension CityX on City {
  String get value {
    switch (this) {
      case City.cairo:
        return "Cairo";
      case City.giza:
        return "Giza";
      case City.alexandria:
        return "Alexandria";
      case City.newCairo:
        return "NewCairo";
      case City.sixthOfOctober:
        return "SixthOfOctober";
      case City.shubra:
        return "Shubra";
      case City.portSaid:
        return "PortSaid";
      case City.suez:
        return "Suez";
      case City.luxor:
        return "Luxor";
      case City.aswan:
        return "Aswan";
      case City.mansoura:
        return "Mansoura";
      case City.tanta:
        return "Tanta";
      case City.ismailia:
        return "Ismailia";
      case City.faiyum:
        return "Faiyum";
      case City.zagazig:
        return "Zagazig";
      case City.damietta:
        return "Damietta";
      case City.asyut:
        return "Asyut";
      case City.minya:
        return "Minya";
      case City.beniSuef:
        return "BeniSuef";
      case City.sohag:
        return "Sohag";
      case City.hurghada:
        return "Hurghada";
      case City.sharmElSheikh:
        return "SharmElSheikh";
      case City.obour:
        return "Obour";
      case City.helwan:
        return "Helwan";
      case City.nasr:
        return "Nasr";
      case City.maadi:
        return "Maadi";
      case City.heliopolis:
        return "Heliopolis";
      case City.dokki:
        return "Dokki";
      case City.mohandessin:
        return "Mohandessin";
      case City.newAdministrativeCapital:
        return "NewAdministrativeCapital";
      case City.elShorouk:
        return "ElShorouk";
      case City.borgElArab:
        return "BorgElArab";
      case City.badr:
        return "Badr";
      case City.tenthOfRamadan:
        return "TenthOfRamadan";
      case City.rehab:
        return "Rehab";
      case City.tagamoa:
        return "Tagamoa";
      case City.sadat:
        return "Sadat";
      case City.benha:
        return "Benha";
      case City.kafrElSheikh:
        return "KafrElSheikh";
      case City.qena:
        return "Qena";
      case City.marsaAlam:
        return "MarsaAlam";
    }
  }
}
