import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/colors.dart';

/// Scannable project card — icon, summary, tags, and store links visible immediately.
class PortfolioProject extends StatelessWidget {
  final String imagePath;
  final String projectName;
  final String description;
  final List<String>? appLinks;
  final String? summary;
  final List<String>? tags;

  const PortfolioProject({
    super.key,
    required this.imagePath,
    required this.projectName,
    required this.description,
    this.appLinks,
    this.summary,
    this.tags,
  });

  Future<void> _open(String link) async {
    final uri = Uri.parse(link);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();
    final blurb = (summary != null && summary!.trim().isNotEmpty)
        ? summary!.trim()
        : _firstLine(description);
    final tagList = tags ?? const <String>[];

    return Container(
      width: 300,
      constraints: const BoxConstraints(minHeight: 300),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: colors.surfaceSolid,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: colors.textColor.withValues(alpha: 0.18),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: _buildImage(56),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  projectName,
                  style: TextStyle(
                    color: colors.whiteColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            blurb,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: colors.textLight,
              fontSize: 13,
              height: 1.45,
            ),
          ),
          if (tagList.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final tag in tagList.take(4))
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: colors.containerBackgroundColor,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: colors.textColor.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Text(
                      tag,
                      style: TextStyle(
                        color: colors.textMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          if (appLinks != null && appLinks!.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: appLinks!.map(_buildPlatformIconButton).toList(),
            ),
          ],
        ],
      ),
    );
  }

  String _firstLine(String text) {
    final cleaned = text
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty && !l.startsWith('Impact'))
        .where((l) => !l.startsWith('•'))
        .take(2)
        .join(' ');
    return cleaned.isEmpty ? text.trim() : cleaned;
  }

  Widget _buildImage(double size) {
    if (imagePath.endsWith('.svg')) {
      return SvgPicture.asset(
        imagePath,
        width: size,
        height: size,
        fit: BoxFit.cover,
      );
    }
    return Image.asset(
      imagePath,
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: size,
          height: size,
          color: AppColors().containerBackgroundColor,
          child: Icon(
            Icons.apps_rounded,
            color: AppColors().secondaryColor,
            size: 28,
          ),
        );
      },
    );
  }

  Widget _buildPlatformIconButton(String link) {
    final isPlayStore = link.contains('play.google.com');
    final isAppStore = link.contains('apps.apple.com');

    final IconData iconData;
    final String tooltip;

    if (isPlayStore) {
      iconData = Icons.android;
      tooltip = 'Google Play';
    } else if (isAppStore) {
      iconData = Icons.phone_iphone;
      tooltip = 'App Store';
    } else {
      iconData = Icons.language;
      tooltip = 'Website';
    }

    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppColors().whiteColor,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () => _open(link),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Icon(
              iconData,
              color: AppColors().secondaryColor,
              size: 20,
            ),
          ),
        ),
      ),
    );
  }
}
