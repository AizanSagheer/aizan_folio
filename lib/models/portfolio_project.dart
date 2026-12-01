import 'platform_link.dart';

enum ProjectPresentation {
  /// Full-width landmark case study (e.g. InFashi).
  landmark,

  /// Secondary featured row (e.g. Astria).
  featured,

  /// Standard gallery tile.
  gallery,
}

class PortfolioProject {
  final String imagePath;
  final String projectName;
  final String description;
  final List<String>? appLinks;
  final String? category;
  final ProjectPresentation presentation;
  final List<PlatformLink>? platforms;
  final String? tagline;
  final String? role;
  final List<String>? highlights;

  PortfolioProject({
    required this.imagePath,
    required this.projectName,
    required this.description,
    this.appLinks,
    this.category,
    this.presentation = ProjectPresentation.gallery,
    this.platforms,
    this.tagline,
    this.role,
    this.highlights,
  });
}
