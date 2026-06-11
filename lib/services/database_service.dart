import 'package:hive/hive.dart';
import '../models/movie_model.dart';

/// Hive NoSQL veritabanı kullanarak film verilerini yerel olarak
/// saklayan (CRUD) servis sınıfı.
class DatabaseService {
  /// Hive kutusunun (box) adı
  static const String _boxName = 'watchlist';

  /// Hive kutusunu açar ve döndürür. Kutu zaten açıksa mevcut kutuyu kullanır.
  Future<Box<MovieModel>> _getBox() async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box<MovieModel>(_boxName);
    }
    return await Hive.openBox<MovieModel>(_boxName);
  }

  /// Verilen filmi izleme listesine kaydeder (aynı film varsa günceller).
  Future<void> addMovie(MovieModel movie) async {
    final box = await _getBox();
    await box.put(movie.id, movie);
  }

  /// Belirtilen ID'ye sahip filmi izleme listesinden siler.
  Future<void> removeMovie(int movieId) async {
    final box = await _getBox();
    await box.delete(movieId);
  }

  /// İzleme listesindeki tüm filmleri yerel veritabanından getirir.
  Future<List<MovieModel>> getWatchlist() async {
    final box = await _getBox();
    return box.values.toList();
  }

  /// Belirli bir filmin izleme listesinde olup olmadığını kontrol eder.
  Future<bool> isMovieInWatchlist(int movieId) async {
    final box = await _getBox();
    return box.containsKey(movieId);
  }
}
