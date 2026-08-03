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
        const SectionTitle(title: 'Skills', fontSize: 32),
        const SizedBox(height: 40),
        Wrap(
          spacing: 24,
          runSpacing: 24,
          alignment: WrapAlignment.center,
          children: [
            for (final skill in skills)
              SkillItem(
                skillName: skill.skillName,
                iconPath: skill.iconPath,
                percentage: skill.percentage.toDouble(),
              ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
