import 'package:flutter/material.dart';

class ProfileColors {
  ProfileColors._();

  static const background = Color(0xFF0A0A12);
  static const surface = Color(0xFF13131E);
  static const heroBg1 = Color(0xFF1C1C2E);
  static const heroBg2 = Color(0xFF16213E);
  static const accent = Color(0xFF4ECCA3);
  static const contactRed = Color(0xFFFF6B6B);
  static const contactGreen = Color(0xFF4ECCA3);
  static const contactOrange = Color(0xFFFFA040);
}

class ProfileTextStyles {
  ProfileTextStyles._();

  static const appBarTitle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: 0.5,
  );

  static const profileName = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: Colors.white,
    letterSpacing: -0.3,
    height: 1.3,
  );

  static const titleBadge = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: ProfileColors.accent,
    letterSpacing: 0.4,
  );

  static const sectionTitle = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w800,
    letterSpacing: 2,
    color: ProfileColors.accent,
  );

  static const infoLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
  );

  static const infoValue = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    height: 1.3,
  );

  static const contactValue = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

  static const quoteSymbol = TextStyle(
    fontSize: 36,
    height: 0.8,
  );

  static const quoteText = TextStyle(
    fontSize: 13,
    height: 1.7,
    fontStyle: FontStyle.italic,
  );
}

class ProfileDecorations {
  ProfileDecorations._();

  static const heroGradient = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [ProfileColors.heroBg1, ProfileColors.heroBg2],
    ),
  );

  static BoxDecoration avatarBorder = BoxDecoration(
    shape: BoxShape.circle,
    border: Border.all(color: ProfileColors.accent, width: 2.5),
    boxShadow: [
      BoxShadow(
        color: ProfileColors.accent.withOpacity(0.28),
        blurRadius: 18,
        spreadRadius: 2,
      ),
    ],
  );

  static BoxDecoration titleBadge = BoxDecoration(
    color: ProfileColors.accent.withOpacity(0.12),
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: ProfileColors.accent.withOpacity(0.3)),
  );

  static BoxDecoration cameraButton = BoxDecoration(
    color: ProfileColors.accent,
    shape: BoxShape.circle,
    border: Border.all(color: ProfileColors.heroBg2, width: 2),
  );

  static BoxDecoration card = BoxDecoration(
    color: ProfileColors.surface,
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: Colors.white.withOpacity(0.07)),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.25),
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ],
  );

  static BoxDecoration sectionTitleBar = BoxDecoration(
    color: ProfileColors.accent,
    borderRadius: BorderRadius.circular(2),
  );

  static BoxDecoration infoIconBox = BoxDecoration(
    color: ProfileColors.accent.withOpacity(0.1),
    borderRadius: BorderRadius.circular(10),
  );

  static BoxDecoration contactIconBox(Color color) => BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      );

  static BoxDecoration backButton = BoxDecoration(
    color: Colors.white.withOpacity(0.07),
    shape: BoxShape.circle,
    border: Border.all(color: Colors.white.withOpacity(0.12)),
  );

  static BoxDecoration divider = BoxDecoration(
    gradient: LinearGradient(
      colors: [
        Colors.white.withOpacity(0.08),
        Colors.transparent,
      ],
    ),
  );
}

class ProfileSpacing {
  ProfileSpacing._();

  static const heroPadding = EdgeInsets.fromLTRB(20, 28, 20, 28);
  static const cardsPadding = EdgeInsets.symmetric(horizontal: 18);
  static const cardPadding = EdgeInsets.all(18);
  static const iconPadding = EdgeInsets.all(8);
  static const titleBadgePad =
      EdgeInsets.symmetric(horizontal: 14, vertical: 5);
  static const cameraBtnPad = EdgeInsets.all(6);
  static const backBtnMargin = EdgeInsets.all(8);
}
