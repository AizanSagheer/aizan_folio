import 'package:flutter/material.dart';
import '../../models/skill.dart';
import 'section_title.dart';
import 'skill_item.dart';

class DashboardSkillsSection extends StatelessWidget {
  final List<Skill> skills;
  const DashboardSkillsSection({super.key, required this.skills});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SectionTitle(title: 'Skills'),
        const SizedBox(height: 40),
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
        const SizedBox(height: 40),
      ],
    );
  }
}
