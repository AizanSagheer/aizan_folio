import 'package:material_ui/material_ui.dart';
import '../../models/portfolio_project.dart';
import '../../utils/colors.dart';
import 'platform_chip_row.dart';

/// Secondary featured project — above the gallery, not a flip card.
class FeaturedProjectRow extends StatelessWidget {
  final PortfolioProject project;
  final bool isMobile;

  const FeaturedProjectRow({
    super.key,
    required this.project,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();
    final highlights = project.highlights ?? const <String>[];
    final platforms = project.platforms ?? const [];
    final imageSize = isMobile ? 72.0 : 96.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ALSO FEATURED',
          style: TextStyle(
            color: colors.textMuted,
            fontSize: isMobile ? 11 : 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.4,
          ),
        ),
        SizedBox(height: isMobile ? 14 : 18),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                project.imagePath,
                width: imageSize,
                height: imageSize,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: imageSize,
                  height: imageSize,
                  color: colors.surfaceSolid,
                  child: Icon(Icons.menu_book_outlined,
                      color: colors.secondaryColor),
                ),
              ),
            ),
            SizedBox(width: isMobile ? 14 : 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.projectName,
                    style: TextStyle(
                      color: colors.whiteColor,
                      fontSize: isMobile ? 20 : 26,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  if (project.tagline != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      project.tagline!,
                      style: TextStyle(
                        color: colors.textLight,
                        fontSize: isMobile ? 13 : 15,
                        height: 1.4,
                      ),
                    ),
                  ],
                  if (project.role != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      project.role!,
                      style: TextStyle(
                        color: colors.textMuted,
                        fontSize: isMobile ? 12 : 13,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        if (platforms.isNotEmpty) ...[
          SizedBox(height: isMobile ? 14 : 18),
          PlatformChipRow(platforms: platforms, compact: isMobile),
        ],
        SizedBox(height: isMobile ? 14 : 18),
        Text(
          project.description,
          style: TextStyle(
            color: colors.textLight,
            fontSize: isMobile ? 13 : 15,
            height: 1.5,
          ),
        ),
        if (highlights.isNotEmpty) ...[
          SizedBox(height: isMobile ? 12 : 16),
          for (final item in highlights) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      color: colors.secondaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(
                      color: colors.whiteColor,
                      fontSize: isMobile ? 13 : 14,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: isMobile ? 6 : 8),
          ],
        ],
      ],
    );
  }
}
