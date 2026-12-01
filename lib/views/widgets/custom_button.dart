import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isActive;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isActive = false,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  final ValueNotifier<bool> isHoveredNotifier = ValueNotifier(false);

  @override
  void dispose() {
    isHoveredNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => isHoveredNotifier.value = true,
      onExit: (_) => isHoveredNotifier.value = false,
      child: ValueListenableBuilder<bool>(
        valueListenable: isHoveredNotifier,
        builder: (context, isHovered, _) {
          final active = widget.isActive || isHovered;
          return TextButton(
            onPressed: widget.onPressed,
            style: ButtonStyle(
              padding: WidgetStateProperty.all(
                const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              ),
              overlayColor: WidgetStateProperty.all(Colors.transparent),
            ),
            child: Text(
              widget.text,
              style: TextStyle(
                color: active
                    ? AppColors().secondaryColor
                    : AppColors().textMuted,
                fontSize: 18,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                letterSpacing: 0.5,
              ),
            ),
          );
        },
      ),
    );
  }
}
