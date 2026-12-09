import 'package:material_ui/material_ui.dart';

/// Design tokens mapped from the Figma portfolio (Desktop - 1).
class AppColors {
  /// Page background — Figma `#121212`
  Color primaryColor = const Color(0xFF121212);

  /// Accent orange — Foundation /Orange/Normal `#FD6F00`
  Color secondaryColor = const Color(0xFFFD6F00);

  /// Gradient end for CTAs
  Color secondaryDark = const Color(0xFFE46400);

  /// Logo gradient end
  Color redColor = const Color(0xFFE60026);

  /// Muted labels — lightened for WCAG AA body contrast on `#121212`
  Color textColor = const Color(0xFFA3A3A3);

  /// Nav inactive / secondary text — `#959595`
  Color textMuted = const Color(0xFF959595);

  /// Card / elevated surface — `rgba(255,255,255,0.04)` on dark
  Color containerBackgroundColor = const Color(0x0AFFFFFF);

  /// Solid dark surface for footer / form fills
  Color surfaceSolid = const Color(0xFF1B1B1B);

  /// Near-white — Foundation /White/Light `#FEFEFE`
  Color whiteColor = const Color(0xFFFEFEFE);

  /// Soft body text on dark — `#DFDFDF`
  Color textLight = const Color(0xFFDFDFDF);

  /// Darker body — `#575757`
  Color textDarker = const Color(0xFF575757);

  Color atmosphereColor = const Color(0xFF121212);

  LinearGradient get accentGradient => const LinearGradient(
        begin: Alignment(-0.9, -0.2),
        end: Alignment(0.9, 0.2),
        colors: [Color(0xFFFD6F00), Color(0xFFE46400)],
      );

  LinearGradient get logoGradient => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [Color(0xFFFA6E00), Color(0xFFE60026)],
      );

  LinearGradient get titleGradient => const LinearGradient(
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
        colors: [
          Color(0xFF984300),
          Color(0xFFFD6F00),
          Color(0xFFCA5900),
        ],
        stops: [0.0, 0.42, 0.9],
      );
}
