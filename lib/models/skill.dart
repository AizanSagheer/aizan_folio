class Skill {
  final String skillName;
  final String iconPath;

  /// When true, icon is recolored for dark backgrounds (black monochrome SVGs).
  final bool tintIcon;

  Skill({
    required this.skillName,
    required this.iconPath,
    this.tintIcon = false,
  });
}
