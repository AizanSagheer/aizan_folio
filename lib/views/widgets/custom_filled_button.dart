import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

/// Figma primary CTA — orange gradient, 8px radius.
class CustomFilledButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final IconData? icon;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const CustomFilledButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.icon,
    this.fontSize = 16,
    this.padding = const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
  });

  @override
  State<CustomFilledButton> createState() => _CustomFilledButtonState();
}

class _CustomFilledButtonState extends State<CustomFilledButton> {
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
          return AnimatedOpacity(
            duration: const Duration(milliseconds: 150),
            opacity: isHovered ? 0.92 : 1,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: AppColors().accentGradient,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: widget.isLoading ? null : widget.onPressed,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: widget.padding,
                    child: widget.isLoading
                        ? SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors().whiteColor,
                            ),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (widget.icon != null) ...[
                                Icon(
                                  widget.icon,
                                  size: 22,
                                  color: AppColors().whiteColor,
                                ),
                                const SizedBox(width: 10),
                              ],
                              Text(
                                widget.text,
                                style: TextStyle(
                                  color: AppColors().whiteColor,
                                  fontSize: widget.fontSize,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.48,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
