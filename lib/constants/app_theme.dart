import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Modern tipografi için

/// ============================================================================
/// AppTheme - Uygulama Tema Sabitleri ve Yapılandırması
/// ============================================================================
/// Bu sınıf, uygulamanın tüm görsel temasını merkezi bir noktadan yönetir.
/// Renkler, tipografi, gölgeler ve ThemeData burada tanımlanır.
///
/// Dark Mode (Karanlık Tema) ağırlıklı, modern ve premium bir tasarım
/// hedeflenmiştir. Renk paleti koyu arka planlar üzerine canlı vurgu
/// renkleri kullanarak sinematik bir atmosfer yaratır.
/// ============================================================================
class AppTheme {
  // ===========================================================================
  // RENK PALETİ
  // ===========================================================================

  /// Ana arka plan rengi - Derin siyah/lacivert tonunda
  /// Sinematik bir karanlık atmosfer oluşturur
  static const Color backgroundColor = Color(0xFF0A0E21);

  /// Yüzey rengi - Kart ve container arka planları için
  /// Ana arka plandan biraz daha açık, derinlik hissi verir
  static const Color surfaceColor = Color(0xFF1D1F33);

  /// Kart arka plan rengi - Film kartları ve liste öğeleri için
  static const Color cardColor = Color(0xFF1A1D35);

  /// Ana vurgu rengi - Butonlar, seçili öğeler ve önemli elementler
  /// Canlı pembe-mor tonunda, dikkat çekici
  static const Color primaryColor = Color(0xFFE94560);

  /// İkincil vurgu rengi - Gradientler ve aksan detaylar için
  /// Altın/amber tonunda, premium his verir
  static const Color accentColor = Color(0xFFFFC947);

  /// Üçüncül renk - Gradientlerde geçiş rengi olarak kullanılır
  static const Color tertiaryColor = Color(0xFF6C63FF);

  /// Ana metin rengi - Başlıklar ve önemli metinler için (beyaz)
  static const Color textPrimary = Color(0xFFFFFFFF);

  /// İkincil metin rengi - Alt başlıklar ve açıklama metinleri (gri)
  static const Color textSecondary = Color(0xFF8D8E98);

  /// Yıldız/puan rengi - Film puanları için altın rengi
  static const Color starColor = Color(0xFFFFD700);

  /// Başarı rengi - Olumlu bildirimler ve onay için yeşil
  static const Color successColor = Color(0xFF2ECC71);

  /// Hata rengi - Hata mesajları ve silme işlemleri için kırmızı
  static const Color errorColor = Color(0xFFE74C3C);

  // ===========================================================================
  // GRADİENTLER
  // ===========================================================================

  /// Ana arka plan gradienti - Ekran arka planlarında kullanılır
  /// Yukarıdan aşağıya doğru koyu lacivertten siyaha geçiş yapar
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0A0E21), // Koyu lacivert (üst)
      Color(0xFF050816), // Daha koyu siyah (alt)
    ],
  );

  /// Buton gradienti - CTA (Call to Action) butonlarında kullanılır
  /// Soldan sağa canlı pembe-mor geçişi
  static const LinearGradient buttonGradient = LinearGradient(
    colors: [
      Color(0xFFE94560), // Pembe-kırmızı
      Color(0xFF6C63FF), // Mor
    ],
  );

  /// Kart overlay gradienti - Film kartlarının üstüne eklenir
  /// Alttan yukarıya doğru siyahtan şeffafa, metin okunabilirliği sağlar
  static const LinearGradient cardOverlayGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [
      Colors.black87, // Koyu siyah (alt - metin alanı)
      Colors.transparent, // Şeffaf (üst - afiş görünür)
    ],
  );

  // ===========================================================================
  // GÖLGE (SHADOW) TANIMLARI
  // ===========================================================================

  /// Kart gölgesi - Film kartlarına derinlik katan gölge
  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.3),
      blurRadius: 15,
      offset: const Offset(0, 5),
    ),
  ];

  /// Parlak vurgu gölgesi - Butonlar ve aktif elementler için
  static List<BoxShadow> glowShadow = [
    BoxShadow(
      color: primaryColor.withValues(alpha: 0.3),
      blurRadius: 20,
      offset: const Offset(0, 5),
    ),
  ];

  // ===========================================================================
  // KENAR YUVARLAMA (BORDER RADIUS)
  // ===========================================================================

  /// Küçük yuvarlatma - Chip'ler ve küçük elementler
  static BorderRadius smallRadius = BorderRadius.circular(8);

  /// Orta yuvarlatma - Kartlar ve container'lar
  static BorderRadius mediumRadius = BorderRadius.circular(12);

  /// Büyük yuvarlatma - Butonlar ve arama çubuğu
  static BorderRadius largeRadius = BorderRadius.circular(20);

  // ===========================================================================
  // THEMEDATA - Flutter Tema Yapılandırması
  // ===========================================================================

  /// darkTheme: Uygulamanın ana tema yapılandırması
  /// MaterialApp widget'ının theme parametresine verilir.
  /// Google Fonts ile modern tipografi, karanlık renk paleti ve
  /// özelleştirilmiş widget temaları içerir.
  static ThemeData get darkTheme {
    return ThemeData(
      // Parlaklık modu: Karanlık tema
      brightness: Brightness.dark,

      // Scaffold (ana ekran) arka plan rengi
      scaffoldBackgroundColor: backgroundColor,

      // Renk şeması - Material Design 3 renk sistemi
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: accentColor,
        surface: surfaceColor,
        error: errorColor,
      ),

      // Kart teması
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: mediumRadius),
      ),

      // AppBar teması
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        iconTheme: const IconThemeData(color: textPrimary),
      ),

      // Metin teması - Google Fonts ile modern tipografi
      textTheme: TextTheme(
        // Büyük başlıklar (ekran başlıkları)
        headlineLarge: GoogleFonts.outfit(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: textPrimary,
        ),
        // Orta başlıklar (bölüm başlıkları)
        headlineMedium: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        // Küçük başlıklar
        headlineSmall: GoogleFonts.outfit(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        // Gövde metni - büyük
        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          color: textPrimary,
        ),
        // Gövde metni - orta
        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          color: textSecondary,
        ),
        // Gövde metni - küçük
        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          color: textSecondary,
        ),
        // Etiket metni - büyük
        labelLarge: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
      ),

      // Alt navigasyon bar teması
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surfaceColor,
        selectedItemColor: primaryColor,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 20,
      ),

      // FloatingActionButton teması
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: textPrimary,
      ),

      // SnackBar teması
      snackBarTheme: SnackBarThemeData(
        backgroundColor: surfaceColor,
        contentTextStyle: GoogleFonts.inter(color: textPrimary),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: mediumRadius),
      ),
    );
  }
}
