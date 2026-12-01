import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/platform_link.dart';
import '../../utils/colors.dart';

class PlatformChipRow extends StatelessWidget {
  final List<PlatformLink> platforms;
  final bool compact;

  const PlatformChipRow({
    super.key,
    required this.platforms,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();
    return Wrap(
      spacing: compact ? 8 : 10,
      runSpacing: compact ? 8 : 10,
      children: [
        for (final platform in platforms)
          _PlatformChip(platform: platform, colors: colors, compact: compact),
      ],
    );
  }
}

class _PlatformChip extends StatelessWidget {
  final PlatformLink platform;
  final AppColors colors;
  final bool compact;

  const _PlatformChip({
    required this.platform,
    required this.colors,
    required this.compact,
  });

  Future<void> _open() async {
    final url = platform.url;
    if (url == null) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final linked = platform.isLinked;
    final child = Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 6 : 8,
      ),
      decoration: BoxDecoration(
        color: linked
            ? colors.secondaryColor.withValues(alpha: 0.14)
            : colors.containerBackgroundColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: linked
              ? colors.secondaryColor.withValues(alpha: 0.55)
              : colors.textMuted.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _iconFor(platform.label),
            size: compact ? 14 : 16,
            color: linked ? colors.secondaryColor : colors.textMuted,
          ),
          const SizedBox(width: 6),
          Text(
            platform.label,
            style: TextStyle(
              color: linked ? colors.whiteColor : colors.textMuted,
              fontSize: compact ? 12 : 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (linked) ...[
            const SizedBox(width: 4),
            Icon(
              Icons.open_in_new,
              size: compact ? 12 : 13,
              color: colors.secondaryColor,
            ),
          ],
        ],
      ),
    );

    if (!linked) return child;
    return InkWell(
      onTap: _open,
      borderRadius: BorderRadius.circular(8),
      child: child,
    );
  }

  IconData _iconFor(String label) {
    switch (label.toLowerCase()) {
      case 'android':
        return Icons.android;
      case 'ios':
      case 'iphone':
        return Icons.phone_iphone;
      case 'macos':
      case 'mac':
        return Icons.desktop_mac_outlined;
      case 'windows':
        return Icons.desktop_windows_outlined;
      case 'web':
        return Icons.language;
      default:
        return Icons.devices_outlined;
    }
  }
}
