import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';
import 'about_content.dart';
import 'rectangle_painter.dart';
import 'section_title.dart';
import 'stats_row.dart';
import '../../utils/images.dart';

class DashboardAboutSection extends StatelessWidget {
  final GlobalKey aboutKey;
  const DashboardAboutSection({super.key, required this.aboutKey});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SectionTitle(title: 'About Me'),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(
            AboutContent.tagline,
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: 16,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 64),
        Container(
          key: aboutKey,
          constraints: const BoxConstraints(maxWidth: 960),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 420,
                height: 380,
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    const RectangleSvgWidget(
                      width: 380,
                      height: 350,
                    ),
                    Positioned(
                      bottom: 12,
                      child: Image.asset(
                        AppImages.aizan,
                        height: 420,
                        width: 420,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 48),
              const Expanded(child: AboutContent()),
            ],
          ),
        ),
        const SizedBox(height: 48),
        const StatsRow(),
        const SizedBox(height: 80),
      ],
    );
  }
}
