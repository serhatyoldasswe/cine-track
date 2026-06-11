import 'package:hive/hive.dart';

/// ============================================================================
/// MovieModel - Film Veri Modeli
/// ============================================================================
/// Bu sınıf, uygulama genelinde kullanılan film veri modelidir.
/// Hem TMDB API'den gelen JSON verilerini parse etmek için,
/// hem de Hive yerel veritabanına kaydetmek için kullanılır.
///
/// Hive veritabanında saklanabilmesi için [HiveObject] sınıfından
/// türetilmiştir ve [@HiveType] ile [@HiveField] anotasyonları
/// kullanılarak serileştirme (serialization) sağlanmıştır.
/// ============================================================================

part 'movie_model.g.dart'; // Hive tarafından otomatik üretilecek dosya

/// [@HiveType] anotasyonu bu sınıfın Hive veritabanında saklanabilir
/// olduğunu belirtir. typeId her model için benzersiz olmalıdır.
@HiveType(typeId: 0)
class MovieModel extends HiveObject {
  /// Filmin TMDB üzerindeki benzersiz kimlik numarası (ID)
  @HiveField(0)
  final int id;

  /// Filmin adı / başlığı
  @HiveField(1)
  final String title;

  /// Filmin afiş resminin URL yolu (TMDB'den gelen kısmi yol)
  /// Örnek: "/abc123.jpg" -> Tam URL: "https://image.tmdb.org/t/p/w500/abc123.jpg"
  @HiveField(2)
  final String posterPath;

  /// Filmin konu özeti / açıklaması
  @HiveField(3)
  final String overview;

  /// Filmin TMDB üzerindeki ortalama kullanıcı puanı (0.0 - 10.0 arası)
  @HiveField(4)
  final double voteAverage;

  /// Filmin vizyon tarihi (YYYY-MM-DD formatında)
  @HiveField(5)
  final String releaseDate;

  /// MovieModel constructor - tüm alanlar zorunludur
  MovieModel({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overview,
    required this.voteAverage,
    required this.releaseDate,
  });

  /// =========================================================================
  /// fromJson - JSON'dan MovieModel Oluşturma (Factory Constructor)
  /// =========================================================================
  /// TMDB API'den gelen JSON (Map) verisini alır ve bir [MovieModel]
  /// nesnesine dönüştürür. API'den null gelebilecek alanlar için
  /// varsayılan değerler atanır (null safety).
  ///
  /// [json] parametresi: API'den dönen tek bir film objesinin Map hali
  /// Örnek kullanım: MovieModel.fromJson(jsonData)
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      // 'id' alanı int olarak gelir, null ise 0 atanır
      id: json['id'] ?? 0,
      // 'title' alanı String olarak gelir, null ise boş string atanır
      title: json['title'] ?? '',
      // 'poster_path' alanı String olarak gelir, null ise boş string atanır
      posterPath: json['poster_path'] ?? '',
      // 'overview' alanı String olarak gelir, null ise boş string atanır
      overview: json['overview'] ?? '',
      // 'vote_average' alanı double'a çevrilir, null ise 0.0 atanır
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      // 'release_date' alanı String olarak gelir, null ise boş string atanır
      releaseDate: json['release_date'] ?? '',
    );
  }

  /// =========================================================================
  /// toJson - MovieModel'den JSON (Map) Oluşturma
  /// =========================================================================
  /// Bu metot, [MovieModel] nesnesini bir `Map<String, dynamic>` yapısına
  /// dönüştürür. Veritabanına kaydetme veya API'ye gönderme gibi
  /// işlemlerde kullanılabilir.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'poster_path': posterPath,
      'overview': overview,
      'vote_average': voteAverage,
      'release_date': releaseDate,
    };
  }

  /// =========================================================================
  /// fullPosterUrl - Tam Afiş URL'sini Döndürme (Getter)
  /// =========================================================================
  /// TMDB API'den gelen posterPath değeri kısmi bir yoldur (örn: "/abc.jpg").
  /// Bu getter, tam URL'yi oluşturarak döndürür.
  /// Eğer posterPath boşsa, boş string döner (placeholder gösterilmesi için).
  String get fullPosterUrl {
    if (posterPath.isEmpty) return '';
    return 'https://image.tmdb.org/t/p/w500$posterPath';
  }

  /// =========================================================================
  /// releaseYear - Vizyon Yılını Döndürme (Getter)
  /// =========================================================================
  /// releaseDate "2024-06-15" formatında gelir. Bu getter sadece yıl
  /// kısmını (ilk 4 karakter) döndürür. Eğer tarih bilgisi yoksa veya
  /// kısa ise "N/A" (Not Available) döner.
  String get releaseYear {
    if (releaseDate.length >= 4) {
      return releaseDate.substring(0, 4);
    }
    return 'N/A';
  }
}
