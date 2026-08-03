import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/colors.dart';
import '../utils/external_links.dart';
import '../utils/images.dart';
import '../models/portfolio_project.dart' as model;
import 'widgets/about_content.dart';
import 'widgets/contact_form_widget.dart';
import 'widgets/footer_widget.dart';
import 'widgets/app_bar.dart';
import 'widgets/skill_item.dart';
import 'widgets/portfolio_project.dart';
import 'widgets/custom_outlined_button.dart';
import 'widgets/responsive_widget.dart';
import 'widgets/profile_photo_with_circle.dart';
import 'widgets/rectangle_painter.dart';
import 'widgets/dashboard_drawer.dart';
import 'widgets/section_title.dart';
import 'widgets/social_icons_row.dart';
import 'widgets/stats_row.dart';
import 'widgets/horizontal_section.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DashboardController _controller = DashboardController();
  final ScrollController _scrollController = ScrollController();
  final ScrollController _skillsScrollController = ScrollController();
  final ScrollController _portfolioScrollController = ScrollController();
  final GlobalKey homeKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey portfolioKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();
  final ValueNotifier<bool> isDownloadingNotifier = ValueNotifier(false);

  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> downloadCV() async {
    isDownloadingNotifier.value = true;
    try {
      await _controller.downloadCV();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to download CV. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      isDownloadingNotifier.value = false;
    }
  }

  Widget _buildPortfolioWithCategories(List<model.PortfolioProject> projects) {
    final Map<String, List<model.PortfolioProject>> groupedProjects = {};
    final List<model.PortfolioProject> uncategorizedProjects = [];

    for (final project in projects) {
      if (project.category != null && project.category!.isNotEmpty) {
        groupedProjects.putIfAbsent(project.category!, () => []).add(project);
      } else {
        uncategorizedProjects.add(project);
      }
    }

    return Column(
      children: [
        if (uncategorizedProjects.isNotEmpty)
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              for (final project in uncategorizedProjects)
                PortfolioProject(
                  imagePath: project.imagePath,
                  projectName: project.projectName,
                  description: project.description,
                  appLinks: project.appLinks,
                ),
            ],
          ),
        for (final entry in groupedProjects.entries) ...[
          SizedBox(
            height: uncategorizedProjects.isNotEmpty ||
                    groupedProjects.keys.first != entry.key
                ? 48
                : 0,
          ),
          _CategoryHeader(
            title: entry.key,
            subtitle: entry.key == 'Precious Metals Trading Platform'
                ? 'A suite of live-rate trading apps for bullion markets — shared architecture, alerts, and real-time updates.'
                : null,
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              for (final project in entry.value)
                PortfolioProject(
                  imagePath: project.imagePath,
                  projectName: project.projectName,
                  description: project.description,
                  appLinks: project.appLinks,
                ),
            ],
          ),
        ],
      ],
    );
  }

  List<Widget> _buildPortfolioHorizontalList(
      List<model.PortfolioProject> projects) {
    final Map<String, List<model.PortfolioProject>> groupedProjects = {};
    final List<model.PortfolioProject> uncategorizedProjects = [];

    for (final project in projects) {
      if (project.category != null && project.category!.isNotEmpty) {
        groupedProjects.putIfAbsent(project.category!, () => []).add(project);
      } else {
        uncategorizedProjects.add(project);
      }
    }

    final List<Widget> widgets = [];

    for (final project in uncategorizedProjects) {
      widgets.add(PortfolioProject(
        imagePath: project.imagePath,
        projectName: project.projectName,
        description: project.description,
        appLinks: project.appLinks,
      ));
      widgets.add(const SizedBox(width: 16));
    }

    for (final entry in groupedProjects.entries) {
      for (final project in entry.value) {
        widgets.add(PortfolioProject(
          imagePath: project.imagePath,
          projectName: project.projectName,
          description: project.description,
          appLinks: project.appLinks,
        ));
        widgets.add(const SizedBox(width: 16));
      }
    }

    return widgets;
  }

  Widget _buildHeroIntro({required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
              fontWeight: FontWeight.w400,
              height: 1.5,
            ),
          ),
        ),
        SizedBox(height: isMobile ? 16 : 24),
        const SocialIconsRow(),
        SizedBox(height: isMobile ? 16 : 28),
        ValueListenableBuilder<bool>(
          valueListenable: isDownloadingNotifier,
          builder: (context, isDownloading, _) {
            return CustomOutlinedButton(
              text: 'Download CV',
              onPressed: downloadCV,
              isLoading: isDownloading,
            );
          },
        ),
      ],
    );
  }

  Widget _buildContactBlock() {
    return Container(
      key: contactKey,
      child: Column(
        children: [
          const SectionTitle(title: 'Contact Me'),
          const SizedBox(height: 20),
          Text(
            'Open to roles and collaborations — happy to chat.',
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          Center(
            child: CustomOutlinedButton(
              text: 'Email me directly',
              onPressed: () async {
                final Uri emailUri = Uri(
                  scheme: 'mailto',
                  path: ExternalLinks.email,
                );
                if (await canLaunchUrl(emailUri)) {
                  await launchUrl(emailUri);
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            ExternalLinks.email,
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Or',
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const ContactFormWidget(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  BoxDecoration get _pageAtmosphere => BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors().atmosphereColor,
            AppColors().primaryColor,
            AppColors().primaryColor,
            AppColors().atmosphereColor.withOpacity(0.85),
          ],
          stops: const [0.0, 0.18, 0.72, 1.0],
        ),
      );

  @override
  void dispose() {
    isDownloadingNotifier.dispose();
    _scrollController.dispose();
    _skillsScrollController.dispose();
    _portfolioScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final useCompactNav = width < 1100;
    final skills = _controller.getSkills();
    final projects = _controller.getProjects();

    return Scaffold(
      backgroundColor: AppColors().primaryColor,
      appBar: CustomAppBar(
        onHomePressed: () {
          _scrollController.animateTo(
            0,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut,
          );
        },
        onAboutPressed: () => scrollToSection(aboutKey),
        onPortfolioPressed: () => scrollToSection(portfolioKey),
        onContactPressed: () => scrollToSection(contactKey),
      ),
      drawer: useCompactNav
          ? DashboardDrawer(
              onHomePressed: () {
                Navigator.of(context).pop();
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
                );
              },
              onAboutPressed: () {
                Navigator.of(context).pop();
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  scrollToSection(aboutKey);
                });
              },
              onPortfolioPressed: () {
                Navigator.of(context).pop();
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  scrollToSection(portfolioKey);
                });
              },
              onContactPressed: () {
                Navigator.of(context).pop();
                scrollToSection(contactKey);
              },
            )
          : null,
      body: DecoratedBox(
        decoration: _pageAtmosphere,
        child: ResponsiveWidget(
          desktop: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: Column(
                    children: [
                      const SizedBox(height: 72),
                      // Hero — brand first, no stats
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(child: _buildHeroIntro(isMobile: false)),
                          const SizedBox(width: 40),
                          const ProfilePhotoWithCircle(),
                        ],
                      ),
                      const SizedBox(height: 100),

                      // About
                      const SectionTitle(title: 'About Me'),
                      const SizedBox(height: 16),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 640),
                        child: Text(
                          AboutContent.tagline,
                          style: TextStyle(
                            color: AppColors().textColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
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
                      // Stats relocated below About
                      const StatsRow(),
                      const SizedBox(height: 100),

                      // Skills
                      const SectionTitle(title: 'Skills'),
                      const SizedBox(height: 36),
                      Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        alignment: WrapAlignment.center,
                        children: [
                          for (final skill in skills)
                            SkillItem(
                              skillName: skill.skillName,
                              iconPath: skill.iconPath,
                            ),
                        ],
                      ),
                      const SizedBox(height: 100),

                      // Portfolio
                      Container(
                        key: portfolioKey,
                        child: Column(
                          children: [
                            const SectionTitle(title: 'Portfolio'),
                            const SizedBox(height: 12),
                            Text(
                              'Selected apps I\'ve shipped — tap a card for details and store links.',
                              style: TextStyle(
                                color: AppColors().textColor,
                                fontSize: 15,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 40),
                            _buildPortfolioWithCategories(projects),
                          ],
                        ),
                      ),
                      const SizedBox(height: 100),
                      _buildContactBlock(),
                    ],
                  ),
                ),
                const FooterWidget(),
              ],
            ),
          ),
          mobile: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _buildHeroIntro(isMobile: true),
                      const SizedBox(height: 28),
                      Center(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final double photoSize =
                                constraints.maxWidth * 0.72;
                            return ProfilePhotoWithCircle(
                              imageSize: photoSize,
                              circleSize: photoSize,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 48),

                      // About
                      const SectionTitle(title: 'About Me'),
                      const SizedBox(height: 12),
                      Text(
                        AboutContent.tagline,
                        style: TextStyle(
                          color: AppColors().textColor,
                          fontSize: 14,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 28),
                      Container(
                        key: aboutKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  final double maxWidth = constraints.maxWidth;
                                  final double rectWidth = maxWidth * 0.7;
                                  final double rectHeight = rectWidth * 0.93;
                                  final double photoSize = rectWidth * 1.1;
                                  final double stackHeight =
                                      rectHeight + (photoSize * 0.3);
                                  return SizedBox(
                                    width: rectWidth,
                                    height: stackHeight,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      clipBehavior: Clip.none,
                                      children: [
                                        Positioned(
                                          top: photoSize * 0.28,
                                          child: RectangleSvgWidget(
                                            width: rectWidth,
                                            height: rectHeight,
                                          ),
                                        ),
                                        Positioned(
                                          bottom: 10,
                                          child: Image.asset(
                                            AppImages.aizan,
                                            height: photoSize + 33,
                                            width: photoSize,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 24),
                            const AboutContent(isMobile: true),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Stats relocated below About
                      const StatsRow(isMobile: true),
                      const SizedBox(height: 48),

                      // Skills — horizontal scroll still works well for chips
                      HorizontalSection(
                        title: 'Skills',
                        height: 180,
                        controller: _skillsScrollController,
                        scrollbarTheme: ScrollbarThemeData(
                          thumbColor: WidgetStateProperty.all(
                            AppColors().secondaryColor,
                          ),
                          thickness: WidgetStateProperty.all(6),
                          radius: const Radius.circular(8),
                        ),
                        children: [
                          for (final skill in skills) ...[
                            SkillItem(
                              skillName: skill.skillName,
                              iconPath: skill.iconPath,
                            ),
                            const SizedBox(width: 12),
                          ],
                        ],
                      ),
                      const SizedBox(height: 48),

                      // Portfolio — horizontal scroll on mobile
                      HorizontalSection(
                        key: portfolioKey,
                        title: 'Portfolio',
                        height: 320,
                        controller: _portfolioScrollController,
                        scrollbarTheme: ScrollbarThemeData(
                          thumbColor: WidgetStateProperty.all(
                            AppColors().secondaryColor,
                          ),
                          thickness: WidgetStateProperty.all(6),
                          radius: const Radius.circular(8),
                        ),
                        children: _buildPortfolioHorizontalList(projects),
                      ),
                      const SizedBox(height: 48),
                      _buildContactBlock(),
                    ],
                  ),
                ),
                const FooterWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _CategoryHeader({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors().whiteColor,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors().textColor,
                fontSize: 13,
                height: 1.45,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
