import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/portfolio_project.dart';
import '../../utils/colors.dart';
import 'custom_filled_button.dart';
import 'custom_outlined_button.dart';
import 'platform_chip_row.dart';

/// Full-width landmark project presentation — not a flip card.
class LandmarkCaseStudy extends StatefulWidget {
  final PortfolioProject project;
  final bool isMobile;

  const LandmarkCaseStudy({
    super.key,
    required this.project,
    this.isMobile = false,
  });

  @override
  State<LandmarkCaseStudy> createState() => _LandmarkCaseStudyState();
}

class _LandmarkCaseStudyState extends State<LandmarkCaseStudy>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final colors = AppColors();
    final isMobile = widget.isMobile;
    final highlights = project.highlights ?? const <String>[];
    final platforms = project.platforms ?? const [];

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'FEATURED CASE STUDY',
          style: TextStyle(
            color: colors.secondaryColor,
            fontSize: isMobile ? 11 : 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.6,
          ),
        ),
        SizedBox(height: isMobile ? 10 : 14),
        Text(
          project.projectName,
          style: TextStyle(
            color: colors.whiteColor,
            fontSize: isMobile ? 34 : 48,
            fontWeight: FontWeight.w800,
            height: 1.1,
            letterSpacing: -0.6,
          ),
        ),
        if (project.tagline != null) ...[
          SizedBox(height: isMobile ? 10 : 12),
          Text(
            project.tagline!,
            style: TextStyle(
              color: colors.textLight,
              fontSize: isMobile ? 15 : 18,
              height: 1.45,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        if (project.role != null) ...[
          SizedBox(height: isMobile ? 10 : 14),
          Text(
            project.role!,
            style: TextStyle(
              color: colors.textMuted,
              fontSize: isMobile ? 13 : 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        if (platforms.isNotEmpty) ...[
          SizedBox(height: isMobile ? 16 : 20),
          PlatformChipRow(platforms: platforms, compact: isMobile),
        ],
        SizedBox(height: isMobile ? 18 : 24),
        Text(
          project.description,
          style: TextStyle(
            color: colors.textLight,
            fontSize: isMobile ? 14 : 16,
            height: 1.55,
          ),
        ),
        if (highlights.isNotEmpty) ...[
          SizedBox(height: isMobile ? 20 : 28),
          Text(
            'Impact',
            style: TextStyle(
              color: colors.whiteColor,
              fontSize: isMobile ? 16 : 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: isMobile ? 10 : 14),
          for (final item in highlights) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: colors.secondaryColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: TextStyle(
                      color: colors.whiteColor,
                      fontSize: isMobile ? 13 : 15,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: isMobile ? 8 : 10),
          ],
        ],
        SizedBox(height: isMobile ? 20 : 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (project.appLinks != null)
              for (final link in project.appLinks!)
                link.contains('play.google.com')
                    ? CustomFilledButton(
                        text: 'Google Play',
                        icon: Icons.android,
                        fontSize: isMobile ? 14 : 16,
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 20 : 28,
                          vertical: 12,
                        ),
                        onPressed: () => _open(link),
                      )
                    : CustomOutlinedButton(
                        text: link.contains('infashi.com')
                            ? 'Visit website'
                            : 'Open link',
                        fontSize: isMobile ? 14 : 16,
                        padding: EdgeInsets.symmetric(
                          horizontal: isMobile ? 20 : 28,
                          vertical: 12,
                        ),
                        onPressed: () => _open(link),
                      ),
          ],
        ),
      ],
    );

    final visual = _CaseStudyVisual(
      imagePath: project.imagePath,
      isMobile: isMobile,
    );

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: visual),
                  const SizedBox(height: 28),
                  content,
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 5, child: content),
                  const SizedBox(width: 48),
                  Expanded(flex: 4, child: visual),
                ],
              ),
      ),
    );
  }
}

class _CaseStudyVisual extends StatelessWidget {
  final String imagePath;
  final bool isMobile;

  const _CaseStudyVisual({
    required this.imagePath,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();
    final size = isMobile ? 180.0 : 260.0;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: isMobile ? 28 : 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            colors.secondaryColor.withValues(alpha: 0.18),
            colors.surfaceSolid,
            colors.primaryColor,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colors.secondaryColor.withValues(alpha: 0.25),
        ),
      ),
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Image.asset(
            imagePath,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Icon(
              Icons.auto_awesome,
              size: 72,
              color: colors.secondaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
