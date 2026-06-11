import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_theme.dart';
import '../models/movie_model.dart';
import '../providers/watchlist_provider.dart';
import 'movie_detail_screen.dart';

/// Kullanıcının Hive veritabanına kaydettiği filmleri listeleyen ekran.
class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WatchlistProvider>(context, listen: false).loadWatchlist();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              Expanded(
                child: Consumer<WatchlistProvider>(
                  builder: (context, watchlistProvider, child) {
                    if (watchlistProvider.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppTheme.primaryColor,
                        ),
                      );
                    }

                    if (watchlistProvider.watchlist.isEmpty) {
                      return _buildEmptyState();
                    }

                    return _buildWatchlist(watchlistProvider);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Ekran başlığını ve kaydedilen film sayısını oluşturur.
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: AppTheme.buttonGradient,
                  borderRadius: AppTheme.smallRadius,
                ),
                child: const Icon(
                  Icons.bookmark_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'İzleme Listem',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Consumer<WatchlistProvider>(
            builder: (context, provider, child) {
              return Text(
                '${provider.watchlist.length} film kayıtlı 📋',
                style: Theme.of(context).textTheme.bodyMedium,
              );
            },
          ),
        ],
      ),
    );
  }

  /// Liste boşken gösterilen arayüz.
  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.surfaceColor,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.bookmark_border_rounded,
                size: 60,
                color: AppTheme.textSecondary.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'İzleme Listen Boş',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Keşfet sayfasından beğendiğin filmleri\nizleme listene ekleyebilirsin!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '🎬 🍿',
              style: TextStyle(fontSize: 40),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWatchlist(WatchlistProvider watchlistProvider) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      itemCount: watchlistProvider.watchlist.length,
      itemBuilder: (context, index) {
        final movie = watchlistProvider.watchlist[index];
        return _buildWatchlistItem(movie, watchlistProvider);
      },
    );
  }

  /// Kaydırarak silme (Dismissible) özellikli film satırı.
  Widget _buildWatchlistItem(MovieModel movie, WatchlistProvider watchlistProvider) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Dismissible(
        key: Key(movie.id.toString()),
        direction: DismissDirection.endToStart,
        background: _buildDismissBackground(),
        confirmDismiss: (direction) async {
          return await _showDeleteConfirmation(movie);
        },
        onDismissed: (direction) {
          watchlistProvider.removeFromWatchlist(movie.id);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.delete_rounded, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${movie.title} listeden silindi',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
              backgroundColor: AppTheme.errorColor.withValues(alpha: 0.9),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        child: _buildMovieListTile(movie),
      ),
    );
  }

  /// Kaydırma sırasında arkada beliren kırmızı silme alanı.
  Widget _buildDismissBackground() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: AppTheme.errorColor.withValues(alpha: 0.2),
        borderRadius: AppTheme.mediumRadius,
        border: Border.all(
          color: AppTheme.errorColor.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.delete_forever_rounded,
            color: AppTheme.errorColor,
            size: 30,
          ),
          SizedBox(height: 4),
          Text(
            'Sil',
            style: TextStyle(
              color: AppTheme.errorColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  /// Film kartı satır yerleşimi (afiş, bilgiler, silme butonu).
  Widget _buildMovieListTile(MovieModel movie) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardColor,
          borderRadius: AppTheme.mediumRadius,
          border: Border.all(
            color: AppTheme.primaryColor.withValues(alpha: 0.1),
            width: 1,
          ),
          boxShadow: AppTheme.cardShadow,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                bottomLeft: Radius.circular(12),
              ),
              child: SizedBox(
                width: 90,
                height: 130,
                child: Hero(
                  tag: 'movie-poster-${movie.id}',
                  child: _buildListPoster(movie),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          size: 13,
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          movie.releaseYear,
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 16,
                          color: AppTheme.starColor,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          movie.voteAverage.toStringAsFixed(1),
                          style: const TextStyle(
                            color: AppTheme.starColor,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          '/ 10',
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      movie.overview.isNotEmpty ? movie.overview : 'Açıklama mevcut değil.',
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 11,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                onPressed: () async {
                  final confirm = await _showDeleteConfirmation(movie);
                  if (confirm == true && mounted) {
                    Provider.of<WatchlistProvider>(context, listen: false).removeFromWatchlist(movie.id);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${movie.title} listeden silindi'),
                          backgroundColor: AppTheme.errorColor.withValues(alpha: 0.9),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  }
                },
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppTheme.errorColor,
                  size: 22,
                ),
                tooltip: 'Sil',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListPoster(MovieModel movie) {
    if (movie.fullPosterUrl.isEmpty) {
      return Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: Icon(
            Icons.movie_outlined,
            size: 30,
            color: AppTheme.textSecondary,
          ),
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: movie.fullPosterUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppTheme.primaryColor,
          ),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: Icon(
            Icons.broken_image_outlined,
            size: 30,
            color: AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }

  /// Silme öncesi onay alan dialog penceresi.
  Future<bool?> _showDeleteConfirmation(MovieModel movie) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppTheme.surfaceColor,
        shape: RoundedRectangleBorder(borderRadius: AppTheme.mediumRadius),
        title: const Text(
          'Filmi Sil',
          style: TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          '"${movie.title}" izleme listenden silinecek.\nEmin misin?',
          style: const TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text(
              'İptal',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Sil',
              style: TextStyle(
                color: AppTheme.errorColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
