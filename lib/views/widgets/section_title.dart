import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final double fontSize;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.fontSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors().whiteColor,
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            letterSpacing: fontSize >= 36 ? 1.2 : 0.6,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 14),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors().textColor,
                fontSize: fontSize >= 36 ? 18 : 14,
                fontWeight: FontWeight.w500,
                height: 1.55,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
