import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';
import '../../utils/images.dart';

class ProfilePhotoWithCircle extends StatelessWidget {
  final double imageSize;
  final double circleSize;

  const ProfilePhotoWithCircle({
    super.key,
    this.imageSize = 300,
    this.circleSize = 500,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: circleSize,
        height: circleSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF181818),
          boxShadow: [
            BoxShadow(
              color: AppColors().secondaryColor.withValues(alpha: 0.25),
              blurRadius: 60,
              spreadRadius: 8,
            ),
          ],
        ),
        child: ClipOval(
          child: Image.asset(
            AppImages.aizanSmiling,
            width: circleSize,
            height: circleSize,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
