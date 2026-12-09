import 'platform_link.dart';

enum ProjectPresentation {
  /// Full-width landmark case study (e.g. InFashi).
  landmark,

  /// Secondary featured row (e.g. WIOT360, Astria).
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
  final List<String>? screenshotPaths;
  final String? webBeforePath;
  final String? webAfterPath;
  final String? techStack;
  final String? summary;
  final List<String>? tags;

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
    this.screenshotPaths,
    this.webBeforePath,
    this.webAfterPath,
    this.techStack,
    this.summary,
    this.tags,
  });
}
