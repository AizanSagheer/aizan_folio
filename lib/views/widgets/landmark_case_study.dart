import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/portfolio_project.dart';
import '../../utils/colors.dart';
import 'custom_filled_button.dart';
import 'custom_outlined_button.dart';
import 'platform_chip_row.dart';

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

    final iconSize = isMobile ? 72.0 : 96.0;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                project.imagePath,
                width: iconSize,
                height: iconSize,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: iconSize,
                  height: iconSize,
                  color: colors.surfaceSolid,
                  child: Icon(
                    Icons.auto_awesome,
                    color: colors.secondaryColor,
                  ),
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
                ],
              ),
            ),
          ],
        ),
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
        if (project.techStack != null) ...[
          SizedBox(height: isMobile ? 12 : 16),
          Text(
            project.techStack!,
            style: TextStyle(
              color: colors.secondaryColor,
              fontSize: isMobile ? 12 : 13,
              fontWeight: FontWeight.w600,
              height: 1.4,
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
      screenshotPaths: project.screenshotPaths ?? const [],
      webBeforePath: project.webBeforePath,
      webAfterPath: project.webAfterPath,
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
  final List<String> screenshotPaths;
  final String? webBeforePath;
  final String? webAfterPath;
  final bool isMobile;

  const _CaseStudyVisual({
    required this.imagePath,
    required this.screenshotPaths,
    required this.isMobile,
    this.webBeforePath,
    this.webAfterPath,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();
    final shots = screenshotPaths.take(2).toList();
    final hasWebPair = webBeforePath != null && webAfterPath != null;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 18 : 24,
        horizontal: isMobile ? 12 : 16,
      ),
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
      child: shots.isEmpty && !hasWebPair
          ? Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Image.asset(
                  imagePath,
                  width: isMobile ? 160 : 220,
                  height: isMobile ? 160 : 220,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    Icons.auto_awesome,
                    size: 72,
                    color: colors.secondaryColor,
                  ),
                ),
              ),
            )
          : Column(
              children: [
                if (hasWebPair)
                  SelectionContainer.disabled(
                    child: _TryOnCompareSlider(
                      beforePath: webBeforePath!,
                      afterPath: webAfterPath!,
                      height: isMobile ? 280 : 360,
                    ),
                  ),
                if (hasWebPair && shots.isNotEmpty)
                  SizedBox(height: isMobile ? 18 : 22),
                if (shots.isNotEmpty)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var i = 0; i < shots.length; i++) ...[
                        if (i > 0) SizedBox(width: isMobile ? 10 : 14),
                        _PhoneFrame(
                          imagePath: shots[i],
                          height: isMobile ? 150.0 : 180.0,
                        ),
                      ],
                    ],
                  ),
              ],
            ),
    );
  }
}

/// Interactive split comparison — same pattern as Infashi's own before/after gallery.
class _TryOnCompareSlider extends StatefulWidget {
  final String beforePath;
  final String afterPath;
  final double height;

  const _TryOnCompareSlider({
    required this.beforePath,
    required this.afterPath,
    required this.height,
  });

  @override
  State<_TryOnCompareSlider> createState() => _TryOnCompareSliderState();
}

class _TryOnCompareSliderState extends State<_TryOnCompareSlider> {
  double _position = 0.5;

  void _updatePosition(Offset local, double width) {
    setState(() {
      _position = (local.dx / width).clamp(0.08, 0.92);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final splitX = width * _position;

        return MouseRegion(
          cursor: SystemMouseCursors.resizeLeftRight,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragUpdate: (details) {
              final box = context.findRenderObject() as RenderBox?;
              if (box == null) return;
              _updatePosition(box.globalToLocal(details.globalPosition), width);
            },
            onTapDown: (details) => _updatePosition(details.localPosition, width),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: width,
                height: widget.height,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // After fills the frame.
                    Image.asset(
                      widget.afterPath,
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                      errorBuilder: (_, __, ___) => ColoredBox(
                        color: colors.surfaceSolid,
                        child: Center(
                          child: Text(
                            'After',
                            style: TextStyle(color: colors.textMuted),
                          ),
                        ),
                      ),
                    ),
                    // Before clipped to the left of the handle.
                    ClipPath(
                      clipper: _BeforeRevealClipper(_position),
                      child: Image.asset(
                        widget.beforePath,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        width: width,
                        height: widget.height,
                        errorBuilder: (_, __, ___) => ColoredBox(
                          color: colors.surfaceSolid,
                          child: Center(
                            child: Text(
                              'Before',
                              style: TextStyle(color: colors.textMuted),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 10,
                      bottom: 10,
                      child: _CompareBadge(label: 'Before', colors: colors),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: _CompareBadge(label: 'After', colors: colors),
                    ),
                    Positioned(
                      left: splitX - 1,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 2,
                        color: Colors.white.withValues(alpha: 0.92),
                      ),
                    ),
                    Positioned(
                      left: splitX - 18,
                      top: widget.height / 2 - 18,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.chevron_left,
                              size: 16,
                              color: colors.primaryColor,
                            ),
                            Icon(
                              Icons.chevron_right,
                              size: 16,
                              color: colors.primaryColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BeforeRevealClipper extends CustomClipper<Path> {
  final double fraction;

  _BeforeRevealClipper(this.fraction);

  @override
  Path getClip(Size size) {
    return Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width * fraction, size.height));
  }

  @override
  bool shouldReclip(covariant _BeforeRevealClipper oldClipper) =>
      oldClipper.fraction != fraction;
}

class _CompareBadge extends StatelessWidget {
  final String label;
  final AppColors colors;

  const _CompareBadge({required this.label, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  final String imagePath;
  final double height;

  const _PhoneFrame({
    required this.imagePath,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    final width = height * (9 / 16);
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A2A), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Center(
          child: Icon(
            Icons.phone_iphone,
            color: AppColors().secondaryColor,
          ),
        ),
      ),
    );
  }
}
