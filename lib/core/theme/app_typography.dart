import 'package:flutter/cupertino.dart';

class AppTypography {
  static const String primaryFont = "Inter";
  static const String displayFont = "Poppins";

  // ===========Display Style===========
static const TextStyle displayLarge = TextStyle(
  fontFamily: displayFont,
  fontSize: 57,
  fontWeight: FontWeight.w700,
  letterSpacing: -0.5,
  height: 1.2
);
  // Display Style
  static const TextStyle displayMedium = TextStyle(
      fontFamily: displayFont,
      fontSize: 45,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      height: 1.2
  );
  // Display Style
  static const TextStyle displaySmall = TextStyle(
      fontFamily: displayFont,
      fontSize: 36,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
      height: 1.2
  );

  // ============ Headline Style =============
  // Display Style
  static const TextStyle headlineLarge = TextStyle(
      fontFamily: primaryFont,
      fontSize: 32,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.3
  );
  static const TextStyle headlineMedium = TextStyle(
      fontFamily: primaryFont,
      fontSize: 28,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.3
  );
  static const TextStyle headlineSmall = TextStyle(
      fontFamily: primaryFont,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      letterSpacing: 0,
      height: 1.3
  );

  // ===== Title Style======
  static const TextStyle titleLarge = TextStyle(
      fontFamily: primaryFont,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.15,
      height: 1.5
  );

  static const TextStyle titleMedium = TextStyle(
      fontFamily: primaryFont,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      height: 1.5
  );
  static const TextStyle titleSmall = TextStyle(
      fontFamily: primaryFont,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      height: 1.5
  );

  // ======= Body Style =======
  static const TextStyle bodyLarge = TextStyle(
      fontFamily: primaryFont,
      fontSize: 16,
      fontWeight: FontWeight.w400,
      letterSpacing: 0.5,
      height: 1.5
  );
  static const TextStyle bodyMedium = TextStyle(
      fontFamily: primaryFont,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.25,
      height: 1.5
  );
  static const TextStyle bodySmall = TextStyle(
      fontFamily: primaryFont,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.4,
      height: 1.5
  );

  // ======== Label Style ==========

  static const TextStyle labelLarge = TextStyle(
      fontFamily: primaryFont,
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
      height: 1.4
  );
  static const TextStyle labelMedium = TextStyle(
      fontFamily: primaryFont,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
      height: 1.3
  );
  static const TextStyle labelSmall = TextStyle(
      fontFamily: primaryFont,
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
      height: 1.3
  );

}