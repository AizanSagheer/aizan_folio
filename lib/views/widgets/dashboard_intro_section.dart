import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';
import 'social_icon.dart';
import 'custom_outlined_button.dart';
import '../../utils/images.dart';
import '../../utils/external_links.dart';

class DashboardIntroSection extends StatelessWidget {
  final bool isMobile;
  final bool isDownloading;
  final VoidCallback downloadCV;
  const DashboardIntroSection({
    super.key,
    required this.isMobile,
    required this.isDownloading,
    required this.downloadCV,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: isMobile ? 24 : 72),
        Text(
          'Hello, I am',
          style: TextStyle(
            color: AppColors().textColor,
            fontSize: isMobile ? 16 : 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Aizan Sagheer',
          style: TextStyle(
            color: AppColors().whiteColor,
            fontSize: isMobile ? 36 : 52,
            fontWeight: FontWeight.w700,
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Flutter Developer',
          style: TextStyle(
            color: AppColors().secondaryColor,
            fontSize: isMobile ? 20 : 26,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: Text(
            'Building polished cross-platform apps for Android, iOS, and web — with a focus on performance and reliability.',
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: isMobile ? 14 : 16,
              height: 1.5,
            ),
          ),
        ),
        SizedBox(height: isMobile ? 16 : 24),
        Row(
          children: [
            SocialIcon(
              icon: AppImages.linkedin,
              url: ExternalLinks.linkedIn,
            ),
            const SizedBox(width: 16),
            SocialIcon(
              icon: AppImages.github,
              url: ExternalLinks.github,
            ),
            const SizedBox(width: 16),
            SocialIcon(
              icon: AppImages.stackoverflow,
              url: ExternalLinks.stackOverflow,
            ),
          ],
        ),
        SizedBox(height: isMobile ? 16 : 28),
        CustomOutlinedButton(
          text: 'Download CV',
          onPressed: downloadCV,
          isLoading: isDownloading,
        ),
      ],
    );
  }
}
