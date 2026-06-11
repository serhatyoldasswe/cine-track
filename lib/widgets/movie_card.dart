import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/movie_model.dart';
import '../constants/app_theme.dart';

/// Film listelerinde ve arama sonuçlarında kullanılan, 
/// film afişi, başlığı, yılı ve puanını gösteren kart widget'ı.
class MovieCard extends StatelessWidget {
  final MovieModel movie;
  final VoidCallback onTap;

  const MovieCard({
    super.key,
    required this.movie,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppTheme.mediumRadius,
          boxShadow: AppTheme.cardShadow,
        ),
        child: ClipRRect(
          borderRadius: AppTheme.mediumRadius,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Film Afişi (Hero animasyonu ile geçiş sağlar)
              Hero(
                tag: 'movie-poster-${movie.id}',
                child: _buildPosterImage(),
              ),

              // Başlık ve bilgilerin okunabilirliği için alt kısma uygulanan gradient
              Container(
                decoration: const BoxDecoration(
                  gradient: AppTheme.cardOverlayGradient,
                ),
              ),

              // Film Bilgileri
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        movie.title,
                        style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            movie.releaseYear,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 11,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(
                                Icons.star_rounded,
                                color: AppTheme.starColor,
                                size: 14,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                movie.voteAverage.toStringAsFixed(1),
                                style: const TextStyle(
                                  color: AppTheme.starColor,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// CachedNetworkImage kullanarak film afişini internetten çeker ve önbelleğe alır.
  Widget _buildPosterImage() {
    if (movie.fullPosterUrl.isEmpty) {
      return Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: Icon(
            Icons.movie_outlined,
            size: 50,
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
            size: 50,
            color: AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
