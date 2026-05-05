enum Governorate {
  cairoGovernorate,
  gizaGovernorate,
  alexandriaGovernorate,
  qalyubiaGovernorate,
  portSaidGovernorate,
  suezGovernorate,
  dakhaliaGovernorate,
  sharkiaGovernorate,
  gharbiaGovernorate,
  monufiaGovernorate,
  behiraGovernorate,
  kafrElSheikhGovernorate,
  damiettaGovernorate,
  ismailiaGovernorate,
  faiyumGovernorate,
  beniSuefGovernorate,
  miniaGovernorate,
  asyutGovernorate,
  sohagGovernorate,
  qenaGovernorate,
  luxorGovernorate,
  aswanGovernorate,
  redSeaGovernorate,
  newValleyGovernorate,
  marsaMatruhGovernorate,
  northSinaiGovernorate,
  southSinaiGovernorate,
}

extension GovernorateX on Governorate {
  String get value {
    switch (this) {
      case Governorate.cairoGovernorate:
        return "CairoGovernorate";
      case Governorate.gizaGovernorate:
        return "GizaGovernorate";
      case Governorate.alexandriaGovernorate:
        return "AlexandriaGovernorate";
      case Governorate.qalyubiaGovernorate:
        return "QalyubiaGovernorate";
      case Governorate.portSaidGovernorate:
        return "PortSaidGovernorate";
      case Governorate.suezGovernorate:
        return "SuezGovernorate";
      case Governorate.dakhaliaGovernorate:
        return "DakhaliaGovernorate";
      case Governorate.sharkiaGovernorate:
        return "SharkiaGovernorate";
      case Governorate.gharbiaGovernorate:
        return "GharbiaGovernorate";
      case Governorate.monufiaGovernorate:
        return "MonufiaGovernorate";
      case Governorate.behiraGovernorate:
        return "BehiraGovernorate";
      case Governorate.kafrElSheikhGovernorate:
        return "KafrElSheikhGovernorate";
      case Governorate.damiettaGovernorate:
        return "DamiettaGovernorate";
      case Governorate.ismailiaGovernorate:
        return "IsmailiaGovernorate";
      case Governorate.faiyumGovernorate:
        return "FaiyumGovernorate";
      case Governorate.beniSuefGovernorate:
        return "BeniSuefGovernorate";
      case Governorate.miniaGovernorate:
        return "MiniaGovernorate";
      case Governorate.asyutGovernorate:
        return "AsyutGovernorate";
      case Governorate.sohagGovernorate:
        return "SohagGovernorate";
      case Governorate.qenaGovernorate:
        return "QenaGovernorate";
      case Governorate.luxorGovernorate:
        return "LuxorGovernorate";
      case Governorate.aswanGovernorate:
        return "AswanGovernorate";
      case Governorate.redSeaGovernorate:
        return "RedSeaGovernorate";
      case Governorate.newValleyGovernorate:
        return "NewValleyGovernorate";
      case Governorate.marsaMatruhGovernorate:
        return "MarsaMatruhGovernorate";
      case Governorate.northSinaiGovernorate:
        return "NorthSinaiGovernorate";
      case Governorate.southSinaiGovernorate:
        return "SouthSinaiGovernorate";
    }
  }
}
