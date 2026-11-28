enum UiStyle {
  classic,
  retro;

  static UiStyle parse(String? value) =>
      values.firstWhere((style) => style.name == value, orElse: () => classic);
}
