import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

/// Shared About copy — written for HR skimability.
class AboutContent extends StatelessWidget {
  final bool isMobile;

  const AboutContent({super.key, this.isMobile = false});

  static const String tagline =
      'Senior Flutter engineer in Abu Dhabi — shipping reliable cross-platform apps with a focus on performance, IoT, and payments.';

  static const List<String> bullets = [
    '6+ years building apps across Android, iOS, web, Windows, and macOS',
    'Hands-on with IoT integrations, real-time sockets/MQTT, and payments (Stripe, Google Pay, Apple Pay)',
    'Migrated native Android apps to Flutter; offline-first with Hive',
    'Cut crashes and render times by up to 60% through targeted performance work',
    'Comfortable with Fastlane, DevTools, FFI, FastAPI/Python, and native Kotlin when needed',
  ];

  @override
  Widget build(BuildContext context) {
    final textSize = isMobile ? 14.0 : 16.0;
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
      ],
    );
  }
}
