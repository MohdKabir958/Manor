import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Exact color palette and typography tokens extracted from https://www.mmanor.ca/.
class ManorColors {
  ManorColors._();

  // Primary Brand / Accent (--theme-color)
  static const Color primary = Color(0xFFC77A63);
  static const Color primaryHover = Color(0xFFA05A48);
  static const Color primaryHoverAlt = Color(0xFFE6A389);
  static const Color primaryTint = Color(0x33C77A63); // rgba(199, 122, 99, 0.20)
  static const Color drawerScrim = Color(0xB3C77A63); // rgba(199, 122, 99, 0.70)

  // Dark Navy / Charcoal Surfaces
  static const Color headerNavy = Color(0xFF2C2A49);
  static const Color darkBg = Color(0xFF252638);
  static const Color darkCard = Color(0xFF303142);
  static const Color footerBottom = Color(0xFF202130);
  static const Color drawerBg = Color(0xFF202020);

  // Light Backgrounds
  static const Color white = Color(0xFFFFFFFF);
  static const Color creamBg = Color(0xFFFAF5F2);
  static const Color formBoxBg = Color(0xFFF8F9FA);

  // Text Colors
  static const Color headingDark = Color(0xFF2B2D42);
  static const Color bodyText = Color(0xFF6E6E6E);
  static const Color mutedText = Color(0xFF797979);
  static const Color cardText = Color(0xFF333333);
  static const Color footerMuted = Color(0xFFBEBEC3);

  // Borders & Accents
  static const Color border = Color(0xFFE5E5E5);
  static const Color borderAlt = Color(0xFFDDDDDD);
  static const Color starGold = Color(0xFFFFBF1A);
  static const Color whiteSubtle = Color(0x40FFFFFF); // rgba(255,255,255,0.25)
  static const Color whiteGlass = Color(0x33FFFFFF); // rgba(255,255,255,0.20)
  static const Color whiteDivider = Color(0x1AFFFFFF); // rgba(255,255,255,0.10)
}

class ManorShadows {
  ManorShadows._();

  static const List<BoxShadow> softCard = [
    BoxShadow(
      color: Color(0x12000000), // rgba(0,0,0,0.07)
      blurRadius: 40,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> roomCard = [
    BoxShadow(
      color: Color(0x1A000000), // rgba(0,0,0,0.10)
      blurRadius: 36,
      offset: Offset(0, 10),
    ),
  ];

  static const List<BoxShadow> bookingForm = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 24,
      offset: Offset(0, 5),
    ),
  ];

  static const List<BoxShadow> reviewCard = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 10,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> stickyHeader = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 15,
      offset: Offset(0, 2),
    ),
  ];
}

class ManorTypography {
  ManorTypography._();

  static TextStyle logo({double fontSize = 28, Color color = ManorColors.white}) {
    return GoogleFonts.corinthia(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.0,
    );
  }

  static TextStyle heroScript({double fontSize = 44, Color color = ManorColors.white}) {
    return GoogleFonts.corinthia(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.15,
      shadows: const [
        Shadow(
          color: Color(0x80000000),
          offset: Offset(2, 2),
          blurRadius: 10,
        ),
      ],
    );
  }

  static TextStyle eyebrow({Color color = ManorColors.primary}) {
    return GoogleFonts.dmSans(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      letterSpacing: 4.5,
      color: color,
    );
  }

  static TextStyle heading({
    double fontSize = 36,
    FontWeight fontWeight = FontWeight.w700,
    Color color = ManorColors.headingDark,
    double height = 1.12,
    double letterSpacing = 0,
  }) {
    return GoogleFonts.cormorant(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle body({
    double fontSize = 15.5,
    FontWeight fontWeight = FontWeight.w400,
    Color color = ManorColors.bodyText,
    double height = 1.7,
  }) {
    return GoogleFonts.dmSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle button({
    double fontSize = 13.5,
    FontWeight fontWeight = FontWeight.w600,
    Color color = ManorColors.white,
    double letterSpacing = 1.1,
  }) {
    return GoogleFonts.dmSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }
}

class ManorTheme {
  ManorTheme._();

  static ThemeData get lightTheme {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: ManorColors.white,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ManorColors.primary,
        primary: ManorColors.primary,
        secondary: ManorColors.darkBg,
        surface: ManorColors.white,
        onPrimary: ManorColors.white,
        onSecondary: ManorColors.white,
        onSurface: ManorColors.headingDark,
      ),
    );

    return base.copyWith(
      textTheme: GoogleFonts.dmSansTextTheme(base.textTheme).copyWith(
        displayLarge: ManorTypography.heading(fontSize: 48),
        displayMedium: ManorTypography.heading(fontSize: 40),
        headlineLarge: ManorTypography.heading(fontSize: 36),
        headlineMedium: ManorTypography.heading(fontSize: 30),
        headlineSmall: ManorTypography.heading(fontSize: 24),
        titleLarge: ManorTypography.heading(fontSize: 22),
        titleMedium: ManorTypography.heading(fontSize: 20),
        bodyLarge: ManorTypography.body(fontSize: 16),
        bodyMedium: ManorTypography.body(fontSize: 15),
        bodySmall: ManorTypography.body(fontSize: 13.5),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ManorColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: ManorColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: ManorColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: ManorColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        hintStyle: ManorTypography.body(fontSize: 14, color: ManorColors.mutedText),
        labelStyle: ManorTypography.body(fontSize: 14, color: ManorColors.cardText),
      ),
      dividerTheme: const DividerThemeData(
        color: ManorColors.border,
        thickness: 1,
      ),
    );
  }
}
