import 'package:aizan_folio/utils/external_links.dart';
import 'package:aizan_folio/views/widgets/shimmer_logo.dart';
import 'package:aizan_folio/views/widgets/social_icon.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';
import '../../utils/colors.dart';
import '../../utils/images.dart';

class FooterWidget extends StatelessWidget {
  final VoidCallback? onHomePressed;
  final VoidCallback? onAboutPressed;
  final VoidCallback? onExperiencePressed;
  final VoidCallback? onPortfolioPressed;
  final VoidCallback? onContactPressed;

  const FooterWidget({
    super.key,
    this.onHomePressed,
    this.onAboutPressed,
    this.onExperiencePressed,
    this.onPortfolioPressed,
    this.onContactPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors().surfaceSolid,
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        children: [
          const ShimmerLogo(fontSize: 36),
          const SizedBox(height: 32),
          Wrap(
            spacing: 28,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              if (onHomePressed != null)
                _FooterLink(label: 'Home', onTap: onHomePressed!),
              if (onAboutPressed != null)
                _FooterLink(label: 'About me', onTap: onAboutPressed!),
              if (onExperiencePressed != null)
                _FooterLink(label: 'Experience', onTap: onExperiencePressed!),
              if (onPortfolioPressed != null)
                _FooterLink(label: 'Portfolio', onTap: onPortfolioPressed!),
              if (onContactPressed != null)
                _FooterLink(label: 'Contact me', onTap: onContactPressed!),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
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
          const SizedBox(height: 32),
          Wrap(
            spacing: 40,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              _ContactInfo(
                icon: Icons.email_outlined,
                text: ExternalLinks.email,
              ),
              _ContactInfo(
                icon: Icons.phone_outlined,
                text: ExternalLinks.phone,
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            width: 280,
            height: 1,
            color: AppColors().textMuted.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Built using ',
                style: TextStyle(
                  color: AppColors().textMuted,
                  fontSize: 14,
                ),
              ),
              SvgPicture.asset(AppImages.flutterLogo, height: 16),
              Text(
                ' with ',
                style: TextStyle(
                  color: AppColors().textMuted,
                  fontSize: 14,
                ),
              ),
              Icon(
                Icons.favorite,
                color: AppColors().secondaryColor,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'Copyright © 2026 Aizan. All rights reserved.',
            style: TextStyle(
              color: AppColors().textMuted,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _FooterLink({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          color: AppColors().textMuted,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ContactInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors().textMuted, size: 20),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: AppColors().textMuted,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}
