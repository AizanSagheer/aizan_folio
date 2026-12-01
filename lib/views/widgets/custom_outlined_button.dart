import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';

class CustomOutlinedButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final double fontSize;
  final EdgeInsetsGeometry padding;

  const CustomOutlinedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.fontSize = 16,
    this.padding = const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
  });

  @override
  State<CustomOutlinedButton> createState() => _CustomOutlinedButtonState();
}

class _CustomOutlinedButtonState extends State<CustomOutlinedButton> {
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
          final borderColor = isHovered
              ? AppColors().secondaryColor
              : AppColors().textMuted;
          final textColor = isHovered
              ? AppColors().whiteColor
              : AppColors().textMuted;
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: borderColor, width: 2),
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
                            color: AppColors().textMuted,
                          ),
                        )
                      : Text(
                          widget.text,
                          style: TextStyle(
                            color: textColor,
                            fontSize: widget.fontSize,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.48,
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
