import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

class AboutContent extends StatelessWidget {
  final bool isMobile;

  const AboutContent({super.key, this.isMobile = false});

  static const String tagline =
      'Senior Flutter Engineer building cross-platform products across mobile, web, and desktop.';

  static const List<String> bullets = [
    '6+ years building apps across Android, iOS, web, Windows, and macOS',
    'Hands-on with IoT integrations, real-time sockets/MQTT, and payments (Stripe, Google Pay, Apple Pay)',
    'Migrated native Android apps to Flutter; offline-first with Hive',
    'Cut crashes and render times by up to 60% through targeted performance work',
    'Comfortable with Fastlane, DevTools, FFI, FastAPI/Python, and native Kotlin when needed',
    'Practices unit/widget testing, CI pipelines, and production monitoring for maintainable releases',
  ];

  @override
  Widget build(BuildContext context) {
    final textSize = isMobile ? 14.0 : 16.0;
    final metaSize = isMobile ? 13.0 : 15.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final bullet in bullets) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 7),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: AppColors().secondaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  bullet,
                  style: TextStyle(
                    color: AppColors().whiteColor,
                    fontSize: textSize,
                    fontWeight: FontWeight.w400,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: isMobile ? 10 : 14),
        ],
        SizedBox(height: isMobile ? 8 : 12),
        _MetaBlock(
          title: 'Education',
          body: 'BS Software Engineering',
          fontSize: metaSize,
        ),
        SizedBox(height: isMobile ? 12 : 16),
        _MetaBlock(
          title: 'Languages',
          body: 'English — Fluent',
          fontSize: metaSize,
        ),
        SizedBox(height: isMobile ? 12 : 16),
        _MetaBlock(
          title: 'Availability',
          body: 'Available with 30-day notice · Open to relocation worldwide',
          fontSize: metaSize,
        ),
      ],
    );
  }
}

class _MetaBlock extends StatelessWidget {
  final String title;
  final String body;
  final double fontSize;

  const _MetaBlock({
    required this.title,
    required this.body,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: AppColors().secondaryColor,
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          body,
          style: TextStyle(
            color: AppColors().textLight,
            fontSize: fontSize,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
