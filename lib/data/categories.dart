enum Categories {
  design,
  painting,
  coding,
  music,
  visualIdentity,
  mathemethics,
}

extension CategoriesX on Categories {
  String get label {
    switch (this) {
      case Categories.design:
        return 'Design';
      case Categories.painting:
        return 'Painting';
      case Categories.coding:
        return 'Coding';
      case Categories.music:
        return 'Music';
      case Categories.visualIdentity:
        return 'Visual Identity';
      case Categories.mathemethics:
        return 'Mathemethics';
    }
  }
}
