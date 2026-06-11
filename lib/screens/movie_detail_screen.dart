import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_theme.dart';
import '../models/movie_model.dart';
import '../providers/watchlist_provider.dart';

/// Bir filmin detay bilgilerini gösteren ve izleme listesine ekleme/çıkarma sağlayan ekran.
class MovieDetailScreen extends StatefulWidget {
  final MovieModel movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  bool _isInWatchlist = false;
  bool _isCheckingWatchlist = true;

  @override
  void initState() {
    super.initState();
    _checkWatchlistStatus();
  }

  // Filmin izleme listesinde olup olmadığını kontrol eder
  Future<void> _checkWatchlistStatus() async {
    final watchlistProvider = Provider.of<WatchlistProvider>(context, listen: false);
    final isInList = await watchlistProvider.isInWatchlist(widget.movie.id);
    setState(() {
      _isInWatchlist = isInList;
      _isCheckingWatchlist = false;
    });
  }

  // Filmi izleme listesine ekler veya listeden çıkarır
  Future<void> _toggleWatchlist() async {
    final watchlistProvider = Provider.of<WatchlistProvider>(context, listen: false);

    if (_isInWatchlist) {
      await watchlistProvider.removeFromWatchlist(widget.movie.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.bookmark_remove_rounded, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${widget.movie.title} listeden çıkarıldı',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.errorColor.withValues(alpha: 0.9),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } else {
      await watchlistProvider.addToWatchlist(widget.movie);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.bookmark_added_rounded, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${widget.movie.title} izleme listesine eklendi',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.successColor.withValues(alpha: 0.9),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }

    setState(() {
      _isInWatchlist = !_isInWatchlist;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: _buildMovieDetails(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomButton(),
    );
  }

  // Kaydırıldığında küçülen afişli üst bar
  SliverAppBar _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: MediaQuery.of(context).size.height * 0.55,
      pinned: true,
      stretch: true,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.4),
          shape: BoxShape.circle,
        ),
        child: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      backgroundColor: AppTheme.backgroundColor,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'movie-poster-${widget.movie.id}',
              child: _buildDetailPoster(),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    AppTheme.backgroundColor.withValues(alpha: 0.8),
                    AppTheme.backgroundColor,
                  ],
                  stops: const [0.0, 0.4, 0.75, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Detay ekranındaki afiş resmi yükleyicisi
  Widget _buildDetailPoster() {
    if (widget.movie.fullPosterUrl.isEmpty) {
      return Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: Icon(
            Icons.movie_outlined,
            size: 100,
            color: AppTheme.textSecondary,
          ),
        ),
      );
    }

    return CachedNetworkImage(
      imageUrl: widget.movie.fullPosterUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) => Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: CircularProgressIndicator(
            color: AppTheme.primaryColor,
          ),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        color: AppTheme.surfaceColor,
        child: const Center(
          child: Icon(
            Icons.broken_image_outlined,
            size: 100,
            color: AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }

  // Film detay bilgilerini içeren gövde
  Widget _buildMovieDetails() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.movie.title,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 28,
                  height: 1.2,
                ),
          ),
          const SizedBox(height: 16),
          _buildInfoChips(),
          const SizedBox(height: 24),
          Text(
            'Konu',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppTheme.primaryColor,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            widget.movie.overview.isNotEmpty
                ? widget.movie.overview
                : 'Bu film için henüz bir açıklama eklenmemiş.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppTheme.textSecondary,
                  height: 1.6,
                ),
          ),
          const SizedBox(height: 24),
          _buildInfoCards(),
        ],
      ),
    );
  }

  // Puan, yıl ve TMDB ID chip etiketleri
  Widget _buildInfoChips() {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      children: [
        _buildChip(
          icon: Icons.star_rounded,
          label: '${widget.movie.voteAverage.toStringAsFixed(1)} / 10',
          iconColor: AppTheme.starColor,
        ),
        _buildChip(
          icon: Icons.calendar_today_rounded,
          label: widget.movie.releaseYear,
          iconColor: AppTheme.accentColor,
        ),
        _buildChip(
          icon: Icons.tag_rounded,
          label: 'TMDB: ${widget.movie.id}',
          iconColor: AppTheme.tertiaryColor,
        ),
      ],
    );
  }

  // Tekil chip widget'ı
  Widget _buildChip({
    required IconData icon,
    required String label,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: AppTheme.largeRadius,
        border: Border.all(
          color: iconColor.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // Puan, Yıl ve Durum kartları listesi
  Widget _buildInfoCards() {
    return Row(
      children: [
        Expanded(
          child: _buildInfoCard(
            title: 'Puan',
            value: widget.movie.voteAverage.toStringAsFixed(1),
            icon: Icons.star_rounded,
            color: AppTheme.starColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildInfoCard(
            title: 'Yıl',
            value: widget.movie.releaseYear,
            icon: Icons.movie_creation_rounded,
            color: AppTheme.accentColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildInfoCard(
            title: 'Durum',
            value: _isInWatchlist ? 'Kayıtlı' : 'Kaydedilmedi',
            icon: _isInWatchlist ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            color: _isInWatchlist ? AppTheme.successColor : AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  // Tekil bilgi kartı
  Widget _buildInfoCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: AppTheme.mediumRadius,
        border: Border.all(
          color: color.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // Alt kısımdaki izleme listesine ekleme/çıkarma butonu
  Widget _buildBottomButton() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.backgroundColor.withValues(alpha: 0.0),
            AppTheme.backgroundColor,
          ],
        ),
      ),
      child: _isCheckingWatchlist
          ? const Center(
              child: CircularProgressIndicator(
                color: AppTheme.primaryColor,
              ),
            )
          : GestureDetector(
              onTap: _toggleWatchlist,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  gradient: _isInWatchlist ? null : AppTheme.buttonGradient,
                  color: _isInWatchlist ? AppTheme.surfaceColor : null,
                  borderRadius: AppTheme.largeRadius,
                  border: _isInWatchlist
                      ? Border.all(
                          color: AppTheme.primaryColor.withValues(alpha: 0.5),
                          width: 1.5,
                        )
                      : null,
                  boxShadow: _isInWatchlist ? null : AppTheme.glowShadow,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isInWatchlist ? Icons.bookmark_remove_rounded : Icons.bookmark_add_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _isInWatchlist ? 'Listeden Çıkar' : 'İzleme Listeme Ekle',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
