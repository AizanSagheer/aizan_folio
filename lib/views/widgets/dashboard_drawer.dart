import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

class DashboardDrawer extends StatelessWidget {
  final VoidCallback onHomePressed;
  final VoidCallback onAboutPressed;
  final VoidCallback onPortfolioPressed;
  final VoidCallback onContactPressed;
  final VoidCallback? onExperiencePressed;
  final VoidCallback? onHirePressed;

  const DashboardDrawer({
    super.key,
    required this.onHomePressed,
    required this.onAboutPressed,
    required this.onPortfolioPressed,
    required this.onContactPressed,
    this.onExperiencePressed,
    this.onHirePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: AppColors().primaryColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: AppColors().accentGradient,
              ),
              child: const Text(
                'Aizan.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            _tile('Home', onHomePressed),
            _tile('About me', onAboutPressed),
            if (onExperiencePressed != null)
              _tile('Experience', onExperiencePressed!),
            _tile('Portfolio', onPortfolioPressed),
            _tile('Contact me', onContactPressed),
            if (onHirePressed != null) _tile('Hire Me', onHirePressed!),
          ],
        ),
      ),
    );
  }

  Widget _tile(String label, VoidCallback onTap) {
    return ListTile(
      title: Text(label, style: TextStyle(color: AppColors().whiteColor)),
      onTap: onTap,
    );
  }
}
