import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../models/experience_item.dart';
import '../../utils/colors.dart';
import 'section_title.dart';

class ExperienceSection extends StatelessWidget {
  final List<ExperienceItem> experiences;
  final bool isMobile;

  const ExperienceSection({
    super.key,
    required this.experiences,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(
          title: 'Experience',
          fontSize: isMobile ? 28 : 40,
          subtitle:
              '6+ years shipping production Flutter apps — from IoT fleets to payments and cross-platform products.',
        ),
        SizedBox(height: isMobile ? 28 : 48),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Column(
            children: [
              for (var i = 0; i < experiences.length; i++) ...[
                _ExperienceEntry(
                  item: experiences[i],
                  isMobile: isMobile,
                  isLast: i == experiences.length - 1,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ExperienceEntry extends StatelessWidget {
  final ExperienceItem item;
  final bool isMobile;
  final bool isLast;

  const _ExperienceEntry({
    required this.item,
    required this.isMobile,
    required this.isLast,
  });

  Future<void> _openCompany() async {
    final url = item.companyUrl;
    if (url == null) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: isMobile ? 18 : 24,
            child: Column(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: colors.secondaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: colors.secondaryColor.withValues(alpha: 0.35),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : (isMobile ? 28 : 40)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      if (item.companyUrl != null)
                        InkWell(
                          onTap: _openCompany,
                          child: Text(
                            item.company,
                            style: TextStyle(
                              color: colors.secondaryColor,
                              fontSize: isMobile ? 18 : 22,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                              decorationColor:
                                  colors.secondaryColor.withValues(alpha: 0.5),
                            ),
                          ),
                        )
                      else
                        Text(
                          item.company,
                          style: TextStyle(
                            color: colors.secondaryColor,
                            fontSize: isMobile ? 18 : 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      Text(
                        item.period,
                        style: TextStyle(
                          color: colors.textMuted,
                          fontSize: isMobile ? 13 : 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.role,
                    style: TextStyle(
                      color: colors.whiteColor,
                      fontSize: isMobile ? 15 : 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.location,
                    style: TextStyle(
                      color: colors.textMuted,
                      fontSize: isMobile ? 12 : 13,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.summary,
                    style: TextStyle(
                      color: colors.textLight,
                      fontSize: isMobile ? 13 : 15,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final highlight in item.highlights) ...[
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 7),
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: colors.secondaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            highlight,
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}
