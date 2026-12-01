import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/colors.dart';
import '../utils/external_links.dart';
import '../models/portfolio_project.dart' as model;
import 'widgets/about_content.dart';
import 'widgets/contact_form_widget.dart';
import 'widgets/footer_widget.dart';
import 'widgets/app_bar.dart';
import 'widgets/skill_item.dart';
import 'widgets/portfolio_project.dart';
import 'widgets/custom_outlined_button.dart';
import 'widgets/custom_filled_button.dart';
import 'widgets/responsive_widget.dart';
import 'widgets/profile_photo_with_circle.dart';
import 'widgets/dashboard_drawer.dart';
import 'widgets/section_title.dart';
import 'widgets/social_icons_row.dart';
import 'widgets/stats_row.dart';
import 'widgets/horizontal_section.dart';
import 'widgets/experience_section.dart';
import 'widgets/landmark_case_study.dart';
import 'widgets/featured_project_row.dart';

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
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey experienceKey = GlobalKey();
  final GlobalKey portfolioKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();
  final ValueNotifier<bool> isDownloadingNotifier = ValueNotifier(false);

  void scrollToSection(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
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

  List<model.PortfolioProject> _galleryProjects(
      List<model.PortfolioProject> projects) {
    return projects
        .where((p) => p.presentation == model.ProjectPresentation.gallery)
        .toList();
  }

  model.PortfolioProject? _landmarkProject(
      List<model.PortfolioProject> projects) {
    for (final p in projects) {
      if (p.presentation == model.ProjectPresentation.landmark) return p;
    }
    return null;
  }

  model.PortfolioProject? _featuredProject(
      List<model.PortfolioProject> projects) {
    for (final p in projects) {
      if (p.presentation == model.ProjectPresentation.featured) return p;
    }
    return null;
  }

  Widget _buildPortfolioBlock({
    required List<model.PortfolioProject> projects,
    required bool isMobile,
  }) {
    final landmark = _landmarkProject(projects);
    final featured = _featuredProject(projects);
    final gallery = _galleryProjects(projects);

    return Column(
      children: [
        SectionTitle(
          title: 'Portfolio',
          fontSize: isMobile ? 28 : 40,
          subtitle: isMobile
              ? null
              : 'Landmark product work first — then selected shipped apps.',
        ),
        SizedBox(height: isMobile ? 28 : 48),
        if (landmark != null) ...[
          LandmarkCaseStudy(project: landmark, isMobile: isMobile),
          SizedBox(height: isMobile ? 48 : 72),
        ],
        if (featured != null) ...[
          FeaturedProjectRow(project: featured, isMobile: isMobile),
          SizedBox(height: isMobile ? 40 : 64),
        ],
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'More work',
            style: TextStyle(
              color: AppColors().whiteColor,
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(height: isMobile ? 16 : 24),
        if (isMobile)
          SizedBox(
            height: 320,
            child: Scrollbar(
              controller: _portfolioScrollController,
              thumbVisibility: true,
              child: ListView(
                controller: _portfolioScrollController,
                scrollDirection: Axis.horizontal,
                children: _buildPortfolioHorizontalList(gallery),
              ),
            ),
          )
        else
          _buildPortfolioGrid(gallery),
      ],
    );
  }

  static const String _schoolBusCategory = 'Parent & Supervisor Apps';
  static const String _clientAppsCategory = 'Selected Client Apps';
  static const String _bullionCategory = 'Precious Metals Trading Platform';

  String? _categorySubtitle(String category) {
    switch (category) {
      case _schoolBusCategory:
        return 'Salama, Hafilaty, and Wathiq apps for school-bus tracking, attendance, and on-trip safety.';
      case _clientAppsCategory:
        return 'Education, social, commerce, and wellness products shipped for clients.';
      case _bullionCategory:
        return 'A suite of live-rate trading apps for bullion markets.';
      default:
        return null;
    }
  }

  Widget _buildCategoryBlock(
    String title,
    List<model.PortfolioProject> projects, {
    bool padTop = true,
  }) {
    final subtitle = _categorySubtitle(title);
    return Column(
      children: [
        if (padTop) const SizedBox(height: 40),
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
          Text(
            subtitle,
            style: TextStyle(color: AppColors().textMuted, fontSize: 13),
            textAlign: TextAlign.center,
          ),
        ],
        const SizedBox(height: 20),
        Wrap(
          spacing: 20,
          runSpacing: 20,
          alignment: WrapAlignment.center,
          children: [
            for (final project in projects)
              PortfolioProject(
                imagePath: project.imagePath,
                projectName: project.projectName,
                description: project.description,
                appLinks: project.appLinks,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildPortfolioGrid(List<model.PortfolioProject> projects) {
    if (projects.isEmpty) {
      return const SizedBox.shrink();
    }

    final Map<String, List<model.PortfolioProject>> grouped = {};
    final List<model.PortfolioProject> uncategorized = [];
    for (final project in projects) {
      if (project.category != null && project.category!.isNotEmpty) {
        grouped.putIfAbsent(project.category!, () => []).add(project);
      } else {
        uncategorized.add(project);
      }
    }

    final schoolBus = grouped.remove(_schoolBusCategory) ?? const [];
    final bullion = grouped.remove(_bullionCategory) ?? const [];
    final otherCategories = grouped.entries.toList();
    final clientApps = [
      ...uncategorized,
      for (final entry in otherCategories) ...entry.value,
    ];

    return Column(
      children: [
        if (schoolBus.isNotEmpty)
          _buildCategoryBlock(_schoolBusCategory, schoolBus, padTop: false),
        if (clientApps.isNotEmpty)
          _buildCategoryBlock(
            _clientAppsCategory,
            clientApps,
            padTop: schoolBus.isNotEmpty,
          ),
        if (bullion.isNotEmpty) _buildCategoryBlock(_bullionCategory, bullion),
      ],
    );
  }

  List<Widget> _buildPortfolioHorizontalList(
      List<model.PortfolioProject> projects) {
    // Keep suite order on mobile: parent/supervisor → client apps → bullion.
    final ordered = [
      ...projects.where((p) => p.category == _schoolBusCategory),
      ...projects.where((p) =>
          p.category != _schoolBusCategory && p.category != _bullionCategory),
      ...projects.where((p) => p.category == _bullionCategory),
    ];
    final widgets = <Widget>[];
    for (final project in ordered) {
      widgets.add(PortfolioProject(
        imagePath: project.imagePath,
        projectName: project.projectName,
        description: project.description,
        appLinks: project.appLinks,
      ));
      widgets.add(const SizedBox(width: 16));
    }
    return widgets;
  }

  Widget _buildHeroIntro({required bool isMobile}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hi I am',
          style: TextStyle(
            color: AppColors().textColor,
            fontSize: isMobile ? 18 : 24,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Aizan Sagheer',
          style: TextStyle(
            color: AppColors().textMuted,
            fontSize: isMobile ? 24 : 28,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 12),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) =>
              AppColors().titleGradient.createShader(bounds),
          child: Text(
            'Flutter Developer',
            softWrap: true,
            style: TextStyle(
              color: AppColors().whiteColor,
              fontSize: isMobile ? 34 : 64,
              fontWeight: FontWeight.w900,
              letterSpacing: isMobile ? 0.8 : 1.5,
              height: 1.15,
            ),
          ),
        ),
        SizedBox(height: isMobile ? 8 : 12),
        Text(
          'Abu Dhabi, UAE',
          style: TextStyle(
            color: AppColors().textMuted,
            fontSize: isMobile ? 14 : 18,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.6,
          ),
        ),
        SizedBox(height: isMobile ? 16 : 24),
        const SocialIconsRow(),
        SizedBox(height: isMobile ? 24 : 40),
        ValueListenableBuilder<bool>(
          valueListenable: isDownloadingNotifier,
          builder: (context, isDownloading, _) {
            return CustomFilledButton(
              text: 'Download CV',
              fontSize: isMobile ? 15 : 18,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 28 : 40,
                vertical: isMobile ? 12 : 12,
              ),
              onPressed: downloadCV,
              isLoading: isDownloading,
            );
          },
        ),
        SizedBox(height: isMobile ? 28 : 48),
        StatsRow(isMobile: isMobile),
      ],
    );
  }

  Widget _buildContactBlock({bool isMobile = false}) {
    return Container(
      key: contactKey,
      width: double.infinity,
      child: Column(
        children: [
          SectionTitle(
            title: 'Contact',
            fontSize: isMobile ? 28 : 40,
          ),
          const ContactFormWidget(),
          const SizedBox(height: 8),
          Text(
            'Or',
            style: TextStyle(color: AppColors().textMuted, fontSize: 14),
          ),
          const SizedBox(height: 16),
          CustomOutlinedButton(
            text: 'Email me directly',
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 40,
              vertical: 12,
            ),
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
          const SizedBox(height: 12),
          Text(
            ExternalLinks.email,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors().textMuted, fontSize: 13),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return DashboardDrawer(
      onHomePressed: () {
        Navigator.of(context).pop();
        _scrollController.animateTo(0,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut);
      },
      onAboutPressed: () {
        Navigator.of(context).pop();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          scrollToSection(aboutKey);
        });
      },
      onExperiencePressed: () {
        Navigator.of(context).pop();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          scrollToSection(experienceKey);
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
    );
  }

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
    final experiences = _controller.getExperience();

    return Scaffold(
      backgroundColor: AppColors().primaryColor,
      appBar: CustomAppBar(
        onHomePressed: () {
          _scrollController.animateTo(0,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut);
        },
        onAboutPressed: () => scrollToSection(aboutKey),
        onExperiencePressed: () => scrollToSection(experienceKey),
        onPortfolioPressed: () => scrollToSection(portfolioKey),
        onContactPressed: () => scrollToSection(contactKey),
      ),
      drawer: useCompactNav ? _buildDrawer() : null,
      body: ColoredBox(
        color: AppColors().primaryColor,
        child: ResponsiveWidget(
          desktop: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 48),
                  child: Column(
                    children: [
                      const SizedBox(height: 48),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(child: _buildHeroIntro(isMobile: false)),
                          const SizedBox(width: 40),
                          const ProfilePhotoWithCircle(),
                        ],
                      ),
                      const SizedBox(height: 120),
                      SectionTitle(
                        title: 'About Me',
                        subtitle: AboutContent.tagline,
                      ),
                      const SizedBox(height: 40),
                      Container(
                        key: aboutKey,
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const AboutContent(),
                            const SizedBox(height: 28),
                            ValueListenableBuilder<bool>(
                              valueListenable: isDownloadingNotifier,
                              builder: (context, isDownloading, _) {
                                return CustomFilledButton(
                                  text: 'Download CV',
                                  icon: Icons.download_rounded,
                                  fontSize: 18,
                                  onPressed: downloadCV,
                                  isLoading: isDownloading,
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 120),
                      Container(
                        key: experienceKey,
                        child: ExperienceSection(experiences: experiences),
                      ),
                      const SizedBox(height: 120),
                      const SectionTitle(title: 'Skills'),
                      const SizedBox(height: 40),
                      Wrap(
                        spacing: 28,
                        runSpacing: 28,
                        alignment: WrapAlignment.center,
                        children: [
                          for (final skill in skills)
                            SkillItem(
                              skillName: skill.skillName,
                              iconPath: skill.iconPath,
                              tintIcon: skill.tintIcon,
                            ),
                        ],
                      ),
                      const SizedBox(height: 120),
                      Container(
                        key: portfolioKey,
                        child: _buildPortfolioBlock(
                          projects: projects,
                          isMobile: false,
                        ),
                      ),
                      const SizedBox(height: 120),
                      _buildContactBlock(),
                    ],
                  ),
                ),
                FooterWidget(
                  onHomePressed: () => _scrollController.animateTo(0,
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeInOut),
                  onAboutPressed: () => scrollToSection(aboutKey),
                  onExperiencePressed: () => scrollToSection(experienceKey),
                  onPortfolioPressed: () => scrollToSection(portfolioKey),
                  onContactPressed: () => scrollToSection(contactKey),
                ),
              ],
            ),
          ),
          mobile: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      _buildHeroIntro(isMobile: true),
                      const SizedBox(height: 28),
                      Center(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final size = constraints.maxWidth * 0.72;
                            return ProfilePhotoWithCircle(
                              imageSize: size,
                              circleSize: size,
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 64),
                      SectionTitle(
                        title: 'About Me',
                        subtitle: AboutContent.tagline,
                        fontSize: 28,
                      ),
                      const SizedBox(height: 24),
                      Container(
                        key: aboutKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AboutContent(isMobile: true),
                            const SizedBox(height: 20),
                            ValueListenableBuilder<bool>(
                              valueListenable: isDownloadingNotifier,
                              builder: (context, isDownloading, _) {
                                return SizedBox(
                                  width: double.infinity,
                                  child: Center(
                                    child: CustomFilledButton(
                                      text: 'Download CV',
                                      icon: Icons.download_rounded,
                                      onPressed: downloadCV,
                                      isLoading: isDownloading,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 64),
                      Container(
                        key: experienceKey,
                        child: ExperienceSection(
                          experiences: experiences,
                          isMobile: true,
                        ),
                      ),
                      const SizedBox(height: 48),
                      HorizontalSection(
                        title: 'Skills',
                        titleFontSize: 28,
                        height: 120,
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
                              tintIcon: skill.tintIcon,
                            ),
                            const SizedBox(width: 16),
                          ],
                        ],
                      ),
                      const SizedBox(height: 48),
                      Container(
                        key: portfolioKey,
                        width: double.infinity,
                        child: _buildPortfolioBlock(
                          projects: projects,
                          isMobile: true,
                        ),
                      ),
                      const SizedBox(height: 48),
                      _buildContactBlock(isMobile: true),
                    ],
                  ),
                ),
                FooterWidget(
                  onHomePressed: () => _scrollController.animateTo(0,
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeInOut),
                  onAboutPressed: () => scrollToSection(aboutKey),
                  onExperiencePressed: () => scrollToSection(experienceKey),
                  onPortfolioPressed: () => scrollToSection(portfolioKey),
                  onContactPressed: () => scrollToSection(contactKey),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
