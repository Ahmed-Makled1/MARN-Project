enum PropertySortByOption {
  newest,
  price,
  rating,
  bedrooms,
  bathrooms,
  squareMeters,
  distance,
}

extension PropertySortByOptionX on PropertySortByOption {
  String get value {
    switch (this) {
      case PropertySortByOption.newest:
        return "Newest";
      case PropertySortByOption.price:
        return "Price";
      case PropertySortByOption.rating:
        return "Rating";
      case PropertySortByOption.bedrooms:
        return "Bedrooms";
      case PropertySortByOption.bathrooms:
        return "Bathrooms";
      case PropertySortByOption.squareMeters:
        return "SquareMeters";
      case PropertySortByOption.distance:
        return "Distance";
    }
  }
}
