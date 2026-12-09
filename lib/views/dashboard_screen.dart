import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/colors.dart';
import '../utils/external_links.dart';
import '../models/portfolio_project.dart' as model;
import 'widgets/about_content.dart';
import 'widgets/copyable_email.dart';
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
  final GlobalKey homeKey = GlobalKey();
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey experienceKey = GlobalKey();
  final GlobalKey portfolioKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();
  final ValueNotifier<bool> isDownloadingNotifier = ValueNotifier(false);
  final ValueNotifier<NavSection> activeSectionNotifier =
      ValueNotifier(NavSection.home);

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateActiveSection);
  }

  void _updateActiveSection() {
    if (_scrollController.hasClients &&
        _scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 24) {
      if (activeSectionNotifier.value != NavSection.contact) {
        activeSectionNotifier.value = NavSection.contact;
      }
      return;
    }

    final entries = <MapEntry<NavSection, GlobalKey>>[
      MapEntry(NavSection.home, homeKey),
      MapEntry(NavSection.about, aboutKey),
      MapEntry(NavSection.experience, experienceKey),
      MapEntry(NavSection.portfolio, portfolioKey),
      MapEntry(NavSection.contact, contactKey),
    ];

    NavSection current = NavSection.home;
    for (final entry in entries) {
      final ctx = entry.value.currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;
      final offset = box.localToGlobal(Offset.zero).dy;
      // Section is considered active once its top crosses ~140px from viewport top.
      if (offset <= 140) {
        current = entry.key;
      }
    }
    if (activeSectionNotifier.value != current) {
      activeSectionNotifier.value = current;
    }
  }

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

  List<model.PortfolioProject> _featuredProjects(
      List<model.PortfolioProject> projects) {
    return projects
        .where((p) => p.presentation == model.ProjectPresentation.featured)
        .toList();
  }

  Widget _buildPortfolioBlock({
    required List<model.PortfolioProject> projects,
    required bool isMobile,
  }) {
    final landmark = _landmarkProject(projects);
    final featured = _featuredProjects(projects);
    final gallery = _galleryProjects(projects);

    return Column(
      children: [
        SectionTitle(
          title: 'Portfolio',
          fontSize: isMobile ? 28 : 40,
        ),
        SizedBox(height: isMobile ? 28 : 48),
        if (landmark != null) ...[
          LandmarkCaseStudy(project: landmark, isMobile: isMobile),
          SizedBox(height: isMobile ? 48 : 72),
        ],
        for (final project in featured) ...[
          FeaturedProjectRow(project: project, isMobile: isMobile),
          SizedBox(height: isMobile ? 40 : 64),
        ],
        if (isMobile)
          SizedBox(
            height: 340,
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

  static const String _clientAppsCategory = 'Selected Client Apps';
  static const String _bullionCategory = 'Precious Metals Trading Platform';

  String? _categorySubtitle(String category) {
    switch (category) {
      case _clientAppsCategory:
        return 'Education, social, commerce, and wellness products shipped for clients.';
      case _bullionCategory:
        return 'Live-rate trading apps for bullion markets.';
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
                summary: project.summary,
                tags: project.tags,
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

    final bullion = grouped.remove(_bullionCategory) ?? const [];
    final otherCategories = grouped.entries.toList();
    final clientApps = [
      ...uncategorized,
      for (final entry in otherCategories) ...entry.value,
    ];

    return Column(
      children: [
        if (clientApps.isNotEmpty)
          _buildCategoryBlock(_clientAppsCategory, clientApps, padTop: false),
        if (bullion.isNotEmpty) _buildCategoryBlock(_bullionCategory, bullion),
      ],
    );
  }

  List<Widget> _buildPortfolioHorizontalList(
      List<model.PortfolioProject> projects) {
    final ordered = [
      ...projects.where((p) => p.category == _clientAppsCategory),
      ...projects.where((p) =>
          p.category != _clientAppsCategory && p.category != _bullionCategory),
      ...projects.where((p) => p.category == _bullionCategory),
    ];
    final widgets = <Widget>[];
    for (final project in ordered) {
      widgets.add(PortfolioProject(
        imagePath: project.imagePath,
        projectName: project.projectName,
        description: project.description,
        appLinks: project.appLinks,
        summary: project.summary,
        tags: project.tags,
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
            color: AppColors().whiteColor,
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
            'Senior Flutter Engineer',
            softWrap: true,
            style: TextStyle(
              color: AppColors().whiteColor,
              fontSize: isMobile ? 30 : 56,
              fontWeight: FontWeight.w900,
              letterSpacing: isMobile ? 0.8 : 1.5,
              height: 1.15,
            ),
          ),
        ),
        SizedBox(height: isMobile ? 8 : 12),
        Text(
          'Abu Dhabi, UAE · Open to Relocation Worldwide',
          style: TextStyle(
            color: AppColors().textMuted,
            fontSize: isMobile ? 14 : 18,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.4,
          ),
        ),
        SizedBox(height: isMobile ? 6 : 8),
        Text(
          'Available with 30-day notice',
          style: TextStyle(
            color: AppColors().textColor,
            fontSize: isMobile ? 13 : 15,
            fontWeight: FontWeight.w500,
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
          const SizedBox(height: 28),
          const CopyableEmail(fontSize: 16),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              CustomFilledButton(
                text: 'Email in Gmail',
                icon: Icons.mail_outline_rounded,
                fontSize: isMobile ? 14 : 16,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 18 : 24,
                  vertical: 12,
                ),
                onPressed: () async {
                  final uri = ExternalLinks.gmailCompose(
                    subject: 'Hello from your portfolio',
                  );
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
              ),
              CustomOutlinedButton(
                text: 'LinkedIn',
                fontSize: isMobile ? 14 : 16,
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 18 : 24,
                  vertical: 12,
                ),
                onPressed: () async {
                  final uri = Uri.parse(ExternalLinks.linkedIn);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
              ),
            ],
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
    _scrollController.removeListener(_updateActiveSection);
    isDownloadingNotifier.dispose();
    activeSectionNotifier.dispose();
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
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: ValueListenableBuilder<NavSection>(
          valueListenable: activeSectionNotifier,
          builder: (context, activeSection, _) {
            return CustomAppBar(
              activeSection: activeSection,
              onHomePressed: () {
                _scrollController.animateTo(0,
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeInOut);
              },
              onAboutPressed: () => scrollToSection(aboutKey),
              onExperiencePressed: () => scrollToSection(experienceKey),
              onPortfolioPressed: () => scrollToSection(portfolioKey),
              onContactPressed: () => scrollToSection(contactKey),
            );
          },
        ),
      ),
      drawer: useCompactNav ? _buildDrawer() : null,
      body: SelectionArea(
        child: ColoredBox(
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
                        Container(
                          key: homeKey,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(child: _buildHeroIntro(isMobile: false)),
                              const SizedBox(width: 40),
                              const ProfilePhotoWithCircle(),
                            ],
                          ),
                        ),
                        const SizedBox(height: 120),
                        Container(
                          key: aboutKey,
                          child: Column(
                            children: [
                              SectionTitle(
                                title: 'About Me',
                                subtitle: AboutContent.tagline,
                              ),
                              const SizedBox(height: 40),
                              ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxWidth: 760),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.center,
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
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Container(
                          key: homeKey,
                          child: _buildHeroIntro(isMobile: true),
                        ),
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
                        Container(
                          key: aboutKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SectionTitle(
                                title: 'About Me',
                                subtitle: AboutContent.tagline,
                                fontSize: 28,
                              ),
                              const SizedBox(height: 24),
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
      ),
    );
  }
}
