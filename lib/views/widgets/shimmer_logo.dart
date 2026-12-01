import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

class ShimmerLogo extends StatelessWidget {
  final double fontSize;

  const ShimmerLogo({super.key, this.fontSize = 30});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => AppColors().logoGradient.createShader(bounds),
      child: Text(
        'Aizan.',
        style: TextStyle(
          color: AppColors().whiteColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.9,
        ),
      ),
    );
  }
}
