import 'package:flutter/material.dart';

/// Animals.uz Zamonaviy Yevropa Uslubi Rang Palitrasi (Euro-Modern Luxe)
/// Royal Azure (#2563EB / #1D4ED8) + Sunset Amber (#F59E0B) + European Alabaster (#F8FAFC)
class AppColors {
  // Asosiy Yevropa Royal Azure Ranglari (Primary Palette)
  static const Color azure = Color(0xFF2563EB); // Royal Azure 600 (Yevropa andozasi)
  static const Color azureDark = Color(0xFF1D4ED8); // To'q Azure 700
  static const Color azureDeep = Color(0xFF1E3A8A); // Chuqur Midnight Azure 900
  static const Color azureLight = Color(0xFF3B82F6); // Yorqin Moviy 500
  static const Color azureBright = Color(0xFF60A5FA); // Ochiq Azure 400
  static const Color azureSoftBg = Color(0xFFEFF6FF); // Azure 50 - nozik nafis fon
  static const Color azureBorder = Color(0xFFBFDBFE); // Azure 200 - nafis moviy chegara

  // Asosiy Brand Ranglar
  static const Color primary = azure;
  static const Color primaryDark = azureDark;
  static const Color primaryAccent = azureLight;
  static const Color primaryLight = azureBright;
  static const Color primarySoft = azureSoftBg;
  static const Color primarySoftBorder = azureBorder;

  // Iliq Sunset Amber & Coral (Narxlar, aksiyalar va chaqiruvlar)
  static const Color amber = Color(0xFFF59E0B);
  static const Color amberDark = Color(0xFFD97706);
  static const Color amberLight = Color(0xFFFDE68A);
  static const Color amberSoft = Color(0xFFFEF3C7);
  static const Color amberDeep = Color(0xFF92400E);
  static const Color coral = Color(0xFFF97316);
  static const Color coralDark = Color(0xFFEA580C);
  static const Color coralSoft = Color(0xFFFFF7ED);

  // Tabiat va Jonivorlar Salomatligi (Alpine Emerald / Mint)
  static const Color emerald = Color(0xFF10B981);
  static const Color emeraldDark = Color(0xFF059669);
  static const Color emeraldDeep = Color(0xFF064E3B);
  static const Color emeraldLight = Color(0xFF34D399);
  static const Color emeraldSoftBg = Color(0xFFECFDF5);
  static const Color emeraldBorder = Color(0xFFA7F3D0);

  // Eski nomlar uchun zamonaviy muvofiqlik (Backward compatibility)
  static const Color neonBardo = azure;
  static const Color neonBardoDeep = azureDark;
  static const Color neonRose = azureLight;
  static const Color neonPink = azureBright;
  static const Color neonSoftBg = azureSoftBg;
  static const Color neonBorder = azureBorder;

  static const Color honey = amber;
  static const Color honeyDark = amberDark;
  static const Color terracotta = coralDark;

  // Orqa Fonlar (TALAB BO'YICHA: ZAMONAVIY YEVROPA USLUBI)
  // Nozik Alabaster / Pearl Slate fon va Sof Oq suzuvchi kartochkalar
  static const Color background = Color(0xFFF8FAFC); // European Alabaster Pearl
  static const Color backgroundAlt = Color(0xFFF1F5F9); // Slate 100
  static const Color surface = Colors.white; // Sof oq suzuvchi yuzalar
  static const Color cardColor = Colors.white;
  static const Color cardWarm = Color(0xFFFAFAFA);
  static const Color cardAzure = Color(0xFFF0F7FF);

  // Chegaralar va Chiziqlar (Nafis 1px Yevropa chegaralari)
  static const Color border = Color(0xFFE2E8F0); // Slate 200
  static const Color borderLight = Color(0xFFF1F5F9); // Slate 100
  static const Color divider = Color(0xFFE2E8F0);
  static const Color borderGreen = emeraldBorder;
  static const Color borderBlue = azureBorder;

  // Matn Ranglari (Yuqori kontrastli Yevropa tipografiyasi)
  static const Color textPrimary = Color(0xFF0F172A); // Midnight Slate 900
  static const Color textSecondary = Color(0xFF475569); // Slate 600
  static const Color textLight = Color(0xFF94A3B8); // Slate 400
  static const Color textAzure = Color(0xFF1D4ED8); // Azure urg'uli matn
  static const Color textBardo = azure;

  // Holatlar va Nufuz
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color favoriteRed = Color(0xFFEF4444);
  static const Color verifiedBlue = Color(0xFF2563EB);

  // Mikronishon Ranglari
  static const Color tagMintBg = Color(0xFFDCFCE7);
  static const Color tagMintText = Color(0xFF065F46);
  static const Color tagEmeraldBg = Color(0xFFECFDF5);
  static const Color tagEmeraldText = Color(0xFF047857);

  static const Color tagHoneyBg = Color(0xFFFEF3C7);
  static const Color tagHoneyText = Color(0xFF92400E);

  static const Color tagPeachBg = Color(0xFFFFF7ED);
  static const Color tagPeachText = Color(0xFFC2410C);

  static const Color tagSkyBg = Color(0xFFEFF6FF);
  static const Color tagSkyText = Color(0xFF1D4ED8);

  static const Color tagLavenderBg = Color(0xFFF5F3FF);
  static const Color tagLavenderText = Color(0xFF6D28D9);

  // Zamonaviy Silliq Yevropa Soyalari (Linear & Revolut uslubi)
  static List<BoxShadow> softCardShadow = [
    BoxShadow(
      color: const Color(0xFF0F172A).withValues(alpha: 0.05),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
    BoxShadow(
      color: azure.withValues(alpha: 0.03),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> hoverCardShadow = [
    BoxShadow(
      color: azure.withValues(alpha: 0.16),
      blurRadius: 24,
      spreadRadius: 1,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: const Color(0xFF0F172A).withValues(alpha: 0.08),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> floatingPillShadow = [
    BoxShadow(
      color: azure.withValues(alpha: 0.22),
      blurRadius: 16,
      spreadRadius: 1,
      offset: const Offset(0, 4),
    ),
  ];

  static List<Shadow> neonTextGlow(Color color, {double blur = 8}) => [
    Shadow(color: color.withValues(alpha: 0.6), blurRadius: blur),
    Shadow(color: color.withValues(alpha: 0.25), blurRadius: blur * 2),
  ];
}
