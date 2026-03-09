enum Category {
  cafe,
  pasteles,
}

// Extensión para obtener el nombre en español
extension CategoryExtension on Category {
  String get displayName {
    switch (this) {
      case Category.cafe:
        return 'CAFÉ';
      case Category.pasteles:
        return 'PASTELES';
    }
  }
}