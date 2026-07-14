import 'package:flutter/material.dart';

abstract final class AppColors {
  static const navy = Color(0xFF081028);
  static const navyDark = Color(0xFF071330);
  static const navySelected = Color(0xFF0B1D45);
  static const navyInk = Color(0xFF111827);
  static const navySoft = Color(0xFF1C1F2E);

  static const blue = Color(0xFF142B6F);
  static const blueHover = Color(0xFF2344A3);
  static const blueDeep = Color(0xFF004499);
  static const bluePrimary = Color(0xFF0066CC);
  static const blueBright = Color(0xFF3B82F6);
  static const blueBrightDark = Color(0xFF2563EB);
  static const blueAccent = Color(0xFF4B7BFF);
  static const blueLink = Color(0xFF1A73E8);
  static const blueDark = Color(0xFF1D4ED8);

  static const gold = Color(0xFFF4B942);
  static const amber = Color(0xFFFFC107);
  static const amberDark = Color(0xFFFFB300);
  static const goldDark = Color(0xFFD4880A);
  static const goldSoft = Color(0xFFFFF4DD);
  static const goldTint = Color(0xFFFFF8EB);

  static const green = Color(0xFF22C55E);
  static const greenDark = Color(0xFF15803D);
  static const green50 = Color(0xFFF0FDF4);
  static const green200 = Color(0xFFBBF7D0);
  static const greenSoft = Color(0xFFE7F8EC);
  static const greenSurface = Color(0xFFF7F9F7);
  static const greenHeader = Color(0xFFE2EBE5);
  static const greenPanel = Color(0xFFF3F7F5);
  static const greenInk = Color(0xFF1E2E24);
  static const greenText = Color(0xFF1A2A20);
  static const greenButton = Color(0xFF2E4D3B);

  static const red = Color(0xFFEF4444);
  static const redDark = Color(0xFFB91C1C);
  static const redAccent = Color(0xFFFF5252);
  static const rejectedOverlay = Color(0x70C21818);
  static const orange = Color(0xFFF59E0B);
  static const orangeSoft = Color(0xFFFFF7ED);
  static const success = Color(0xFF2ECC71);
  static const info = Color(0xFF4A90E2);
  static const warning = Color(0xFFF59E0B);
  static const danger = Color(0xFFEF4444);

  static const textPrimary = Color(0xFF111827);
  static const textSecondary = Color(0xFF5E6472);
  static const bodyText = Color(0xFF1C1F2E);
  static const gray50 = Color(0xFFF9FAFB);
  static const gray100 = Color(0xFFF3F4F6);
  static const gray200 = Color(0xFFE5E7EB);
  static const gray300 = Color(0xFFD1D5DB);
  static const gray400 = Color(0xFF9CA3AF);
  static const gray500 = Color(0xFF6B7280);
  static const gray600 = Color(0xFF4B5563);
  static const gray700 = Color(0xFF374151);
  static const background = Color(0xFFF5F6FA);
  static const bg = background;
  static const backgroundAlt = Color(0xFFF5F7FB);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceSubtle = Color(0xFFFBFDFF);
  static const surfaceMobile = Color(0xFFEFEEEE);
  static const surfaceMuted = Color(0xFFFAFBFC);
  static const fieldFill = Color(0xFFFAFBFC);
  static const disabledFill = Color(0xFFE5E7EB);
  static const border = Color(0xFFE5E7EB);
  static const borderStrong = Color(0xFFD1D5DB);
  static const panelBorder = Color(0xFFEAEAEA);
  static const shadow = Color(0x0D000000);
  static const overlay = Color(0x80000000);

  static const black = Color(0xFF000000);
  static const black87 = Color(0xDD000000);
  static const black54 = Color(0x8A000000);
  static const black26 = Color(0x42000000);
  static const white = Color(0xFFFFFFFF);
  static const white70 = Color(0xB3FFFFFF);
  static const white54 = Color(0x8AFFFFFF);
  static const white38 = Color(0x62FFFFFF);
  static const white24 = Color(0x3DFFFFFF);
  static const transparent = Color(0x00000000);

  static const softBlue = Color(0xFFE8EEFF);
  static const blueBright50 = Color(0xFFEFF6FF);
  static const blueBright100 = Color(0xFFDBEAFE);
  static const blueBright700 = Color(0xFF1D4ED8);
  static const blueBright900 = Color(0xFF1E3A8A);
  static const softPurple = Color(0xFFF1EBFF);
  static const purpleSoft = softPurple;
  static const purple = Color(0xFF8B5CF6);
  static const accentPurple = Color(0xFF7C5CFC);
  static const softGreen = Color(0xFFE7F8EC);
  static const softGreenAlt = Color(0xFFE8F8EC);
  static const softYellow = Color(0xFFFFF4DD);
  static const softAmber = Color(0xFFFFF8EB);
  static const bannerBg = Color(0xFFFFFBF2);
  static const uploadGoldSurface = Color(0xFFFDF7E8);
  static const bannerBorder = Color(0xFFF0E6D3);
  static const hintBg = Color(0xFFEEF2FF);
  static const hintBorder = Color(0xFFC7D2FE);
  static const hintText = Color(0xFF4338CA);
  static const hintIcon = Color(0xFF6366F1);
  static const indigo = Color(0xFF6366F1);
  static const indigoSoft = Color(0xFF818CF8);
  static const indigoTint = Color(0xFFF0F1FF);
  static const teal = Color(0xFF14B8A6);
  static const brown = Color(0xFF795548);
  static const blueGrey = Color(0xFF607D8B);

  static const googleBlue = Color(0xFF4285F4);
  static const googleText = Color(0xFF202124);
  static const googleBody = Color(0xFF3C4043);
  static const microsoftBlue = Color(0xFF00A4EF);

  static Color forStatus(String status) {
    return switch (status.toLowerCase()) {
      'active' || 'healthy' || 'read' || 'completed' || 'approved' => greenDark,
      'critical' || 'suspended' || 'rejected' || 'error' => redDark,
      'high' || 'expiring' || 'draft' || 'review' || 'unread' => warning,
      _ => blueDark,
    };
  }

  static Color forSubject(String subject) {
    final value = subject.toLowerCase();
    if (value.contains('math')) return orange;
    if (value.contains('physics')) return indigo;
    if (value.contains('chemistry')) return teal;
    if (value.contains('biology')) return green;
    if (value.contains('english')) return purple;
    if (value.contains('computer') || value.contains('code')) {
      return blueBright;
    }
    if (value.contains('history')) return brown;
    if (value.contains('geography')) return blueGrey;
    if (value.contains('economics') || value.contains('business')) {
      return amber;
    }
    return blue;
  }

  static Color forMetadataTag(String tag) {
    final value = tag.toLowerCase();
    if (value.startsWith('optionarea')) return orange;
    if (value == 'questionarea') return red;
    if (value == 'correctanswerarea' || value == 'numericalanswerarea') {
      return green;
    }
    if (value == 'solutionarea') return purple;
    if (value == 'ignorearea') return gray500;
    return blue;
  }
}
