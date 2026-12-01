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
  String _selectedPortfolioFilter = 'All';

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

  List<String> _portfolioFilters(List<model.PortfolioProject> projects) {
    final cats = <String>{};
    for (final p in projects) {
      if (p.category != null && p.category!.isNotEmpty) {
        cats.add(p.category!);
      }
    }
    return ['All', ...cats];
  }

  List<model.PortfolioProject> _filteredProjects(
      List<model.PortfolioProject> projects) {
    if (_selectedPortfolioFilter == 'All') return projects;
    return projects
        .where((p) => p.category == _selectedPortfolioFilter)
        .toList();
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
        _buildPortfolioFilters(gallery, compact: isMobile),
        SizedBox(height: isMobile ? 20 : 32),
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

  Widget _buildPortfolioFilters(List<model.PortfolioProject> projects,
      {bool compact = false}) {
    final filters = _portfolioFilters(projects);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final filter in filters) ...[
            _FilterChip(
              label: filter,
              selected: _selectedPortfolioFilter == filter,
              compact: compact,
              onTap: () => setState(() => _selectedPortfolioFilter = filter),
            ),
            SizedBox(width: compact ? 10 : 16),
          ],
        ],
      ),
    );
  }

  Widget _buildPortfolioGrid(List<model.PortfolioProject> projects) {
    final filtered = _filteredProjects(projects);
    if (filtered.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'No projects in this category yet.',
          style: TextStyle(color: AppColors().textMuted),
        ),
      );
    }

    final Map<String, List<model.PortfolioProject>> grouped = {};
    final List<model.PortfolioProject> uncategorized = [];
    for (final project in filtered) {
      if (project.category != null &&
          project.category!.isNotEmpty &&
          _selectedPortfolioFilter == 'All') {
        grouped.putIfAbsent(project.category!, () => []).add(project);
      } else if (project.category == null || project.category!.isEmpty) {
        uncategorized.add(project);
      } else {
        uncategorized.add(project);
      }
    }

    if (_selectedPortfolioFilter != 'All') {
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        alignment: WrapAlignment.center,
        children: [
          for (final project in filtered)
            PortfolioProject(
              imagePath: project.imagePath,
              projectName: project.projectName,
              description: project.description,
              appLinks: project.appLinks,
            ),
        ],
      );
    }

    return Column(
      children: [
        if (uncategorized.isNotEmpty)
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              for (final project in uncategorized)
                PortfolioProject(
                  imagePath: project.imagePath,
                  projectName: project.projectName,
                  description: project.description,
                  appLinks: project.appLinks,
                ),
            ],
          ),
        for (final entry in grouped.entries) ...[
          const SizedBox(height: 40),
          Text(
            entry.key,
            style: TextStyle(
              color: AppColors().whiteColor,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (entry.key == 'Precious Metals Trading Platform') ...[
            const SizedBox(height: 8),
            Text(
              'A suite of live-rate trading apps for bullion markets.',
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
    final filtered = _filteredProjects(projects);
    final widgets = <Widget>[];
    for (final project in filtered) {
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
        SizedBox(height: isMobile ? 16 : 24),
        const SocialIconsRow(),
        SizedBox(height: isMobile ? 24 : 40),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            CustomFilledButton(
              text: 'Hire Me',
              fontSize: isMobile ? 15 : 18,
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? 28 : 40,
                vertical: isMobile ? 12 : 12,
              ),
              onPressed: () => scrollToSection(contactKey),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: isDownloadingNotifier,
              builder: (context, isDownloading, _) {
                return CustomOutlinedButton(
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
          ],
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
            title: 'Contact me',
            fontSize: isMobile ? 28 : 40,
            subtitle:
                'Based in Abu Dhabi, UAE · Open to full-time roles and collaborations.',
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
      onHirePressed: () {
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
        onHirePressed: () => scrollToSection(contactKey),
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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 16 : 28,
          vertical: compact ? 10 : 12,
        ),
        decoration: BoxDecoration(
          gradient: selected ? AppColors().accentGradient : null,
          color: selected ? null : const Color(0x14FFFFFF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? AppColors().whiteColor : const Color(0xFFC6C6C6),
            fontSize: compact ? 12 : 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}
