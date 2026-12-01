import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../utils/colors.dart';

/// Compact skill tile: icon + label (no proficiency percentage).
class SkillItem extends StatelessWidget {
  final String skillName;
  final String iconPath;
  final bool tintIcon;

  const SkillItem({
    super.key,
    required this.skillName,
    required this.iconPath,
    this.tintIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors();
    return SizedBox(
      width: 120,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 72,
            width: 72,
            decoration: BoxDecoration(
              color: colors.surfaceSolid,
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.secondaryColor.withValues(alpha: 0.45),
              ),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              iconPath,
              height: 32,
              width: 32,
              colorFilter: tintIcon
                  ? ColorFilter.mode(colors.whiteColor, BlendMode.srcIn)
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            skillName,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: colors.whiteColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }
}
