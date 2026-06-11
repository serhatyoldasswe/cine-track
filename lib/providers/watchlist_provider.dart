import 'package:flutter/material.dart';
import '../models/movie_model.dart';
import '../services/database_service.dart';

/// Kullanıcının yerel izleme listesini (watchlist) yöneten Provider.
class WatchlistProvider extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();

  List<MovieModel> _watchlist = [];
  bool _isLoading = false;

  List<MovieModel> get watchlist => _watchlist;
  bool get isLoading => _isLoading;

  /// İzleme listesini yerel veritabanından yükler.
  Future<void> loadWatchlist() async {
    _isLoading = true;
    notifyListeners();

    _watchlist = await _dbService.getWatchlist();

    _isLoading = false;
    notifyListeners();
  }

  /// Belirtilen filmi izleme listesine ekler ve listeyi günceller.
  Future<void> addToWatchlist(MovieModel movie) async {
    await _dbService.addMovie(movie);
    await loadWatchlist();
  }

  /// Belirtilen filmi izleme listesinden çıkarır ve listeyi günceller.
  Future<void> removeFromWatchlist(int movieId) async {
    await _dbService.removeMovie(movieId);
    await loadWatchlist();
  }

  /// Filmin izleme listesinde olup olmadığını kontrol eder.
  Future<bool> isInWatchlist(int movieId) async {
    return await _dbService.isMovieInWatchlist(movieId);
  }
}
