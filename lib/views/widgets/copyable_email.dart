import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../../utils/colors.dart';
import '../../utils/external_links.dart';

/// Email address with a one-tap copy control for hiring managers.
class CopyableEmail extends StatelessWidget {
  final double fontSize;
  final Color? textColor;

  const CopyableEmail({
    super.key,
    this.fontSize = 13,
    this.textColor,
  });

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: ExternalLinks.email));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Email copied'),
        backgroundColor: AppColors().surfaceSolid,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = textColor ?? AppColors().textMuted;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: SelectableText(
            ExternalLinks.email,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: fontSize,
            ),
          ),
        ),
        const SizedBox(width: 4),
        IconButton(
          tooltip: 'Copy email',
          onPressed: () => _copy(context),
          icon: Icon(Icons.copy_rounded, size: 18, color: color),
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
        ),
      ],
    );
  }
}
