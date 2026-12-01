import 'package:aizan_folio/views/widgets/custom_button.dart';
import 'package:aizan_folio/views/widgets/shimmer_logo.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onAboutPressed;
  final VoidCallback onPortfolioPressed;
  final VoidCallback onContactPressed;
  final VoidCallback onHomePressed;
  final VoidCallback? onExperiencePressed;

  const CustomAppBar({
    super.key,
    required this.onAboutPressed,
    required this.onPortfolioPressed,
    required this.onContactPressed,
    required this.onHomePressed,
    this.onExperiencePressed,
  });

  @override
  Widget build(BuildContext context) {
    final showDrawerNav = MediaQuery.of(context).size.width < 1100;
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: showDrawerNav,
      title: Row(
        children: [
          const ShimmerLogo(),
          const Spacer(),
          if (!showDrawerNav) ...[
            CustomButton(text: 'Home', onPressed: onHomePressed, isActive: true),
            const SizedBox(width: 28),
            CustomButton(text: 'About me', onPressed: onAboutPressed),
            const SizedBox(width: 28),
            if (onExperiencePressed != null)
              CustomButton(text: 'Experience', onPressed: onExperiencePressed!),
            if (onExperiencePressed != null) const SizedBox(width: 28),
            CustomButton(text: 'Portfolio', onPressed: onPortfolioPressed),
            const SizedBox(width: 28),
            CustomButton(text: 'Contact', onPressed: onContactPressed),
          ],
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
