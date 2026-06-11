import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_theme.dart';
import '../models/movie_model.dart';
import '../providers/movie_provider.dart';
import '../widgets/movie_card.dart';
import 'movie_detail_screen.dart';

/// Haftanın trend ve popüler filmlerini listeleyen, arama desteği sunan keşfet ekranı.
class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadMovies();
    });
  }

  /// Trend ve popüler filmleri API'den çeker.
  void _loadMovies() {
    final movieProvider = Provider.of<MovieProvider>(context, listen: false);
    movieProvider.fetchTrendingMovies();
    movieProvider.fetchPopularMovies();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
              _buildSearchBar(),
              Expanded(
                child: Consumer<MovieProvider>(
                  builder: (context, movieProvider, child) {
                    if (movieProvider.isLoading && movieProvider.trendingMovies.isEmpty) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppTheme.primaryColor,
                        ),
                      );
                    }

                    if (movieProvider.errorMessage != null && movieProvider.trendingMovies.isEmpty) {
                      return _buildErrorWidget(movieProvider.errorMessage!);
                    }

                    if (movieProvider.isSearching) {
                      return _buildSearchResults(movieProvider);
                    }

                    return _buildMainContent(movieProvider);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Ekranın üst kısmındaki uygulama başlığını oluşturur.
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
                  Icons.movie_filter_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'CineTrack',
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Film dünyasını keşfet 🎬',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  /// Film arama giriş alanını oluşturur.
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: AppTheme.largeRadius,
          border: Border.all(
            color: AppTheme.primaryColor.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: TextField(
          controller: _searchController,
          style: const TextStyle(color: AppTheme.textPrimary),
          decoration: InputDecoration(
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: AppTheme.textSecondary,
            ),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      Icons.clear_rounded,
                      color: AppTheme.textSecondary,
                    ),
                    onPressed: () {
                      _searchController.clear();
                      Provider.of<MovieProvider>(context, listen: false).clearSearch();
                      setState(() {});
                    },
                  )
                : null,
            hintText: 'Film ara...',
            hintStyle: const TextStyle(color: AppTheme.textSecondary),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          onChanged: (value) {
            setState(() {});
            if (value.length >= 2) {
              Provider.of<MovieProvider>(context, listen: false).searchMovies(value);
            } else if (value.isEmpty) {
              Provider.of<MovieProvider>(context, listen: false).clearSearch();
            }
          },
          onSubmitted: (value) {
            if (value.isNotEmpty) {
              Provider.of<MovieProvider>(context, listen: false).searchMovies(value);
            }
          },
          textInputAction: TextInputAction.search,
        ),
      ),
    );
  }

  /// Trend ve popüler filmleri barındıran ana içerik alanını oluşturur.
  Widget _buildMainContent(MovieProvider movieProvider) {
    return RefreshIndicator(
      color: AppTheme.primaryColor,
      backgroundColor: AppTheme.surfaceColor,
      onRefresh: () async {
        _loadMovies();
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('🔥 Haftanın Trendleri'),
            _buildTrendingSection(movieProvider),
            const SizedBox(height: 24),
            _buildSectionTitle('⭐ Popüler Filmler'),
            _buildPopularGrid(movieProvider),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.headlineSmall,
      ),
    );
  }

  /// Haftanın trend filmlerini yatay listede gösterir.
  Widget _buildTrendingSection(MovieProvider movieProvider) {
    if (movieProvider.trendingMovies.isEmpty) {
      return const SizedBox(
        height: 220,
        child: Center(
          child: Text(
            'Trend filmler yükleniyor...',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ),
      );
    }

    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: movieProvider.trendingMovies.length > 10 ? 10 : movieProvider.trendingMovies.length,
        itemBuilder: (context, index) {
          final movie = movieProvider.trendingMovies[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: SizedBox(
              width: 150,
              child: MovieCard(
                movie: movie,
                onTap: () => _navigateToDetail(movie),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Popüler filmleri 2 sütunlu grid yapısında gösterir.
  Widget _buildPopularGrid(MovieProvider movieProvider) {
    if (movieProvider.popularMovies.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'Popüler filmler yükleniyor...',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.65,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: movieProvider.popularMovies.length,
        itemBuilder: (context, index) {
          final movie = movieProvider.popularMovies[index];
          return MovieCard(
            movie: movie,
            onTap: () => _navigateToDetail(movie),
          );
        },
      ),
    );
  }

  /// Film arama sonuçlarını 2 sütunlu grid olarak gösterir.
  Widget _buildSearchResults(MovieProvider movieProvider) {
    if (movieProvider.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: AppTheme.primaryColor,
        ),
      );
    }

    if (movieProvider.searchResults.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 80,
              color: AppTheme.textSecondary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            const Text(
              'Sonuç bulunamadı',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Farklı bir arama terimi deneyin',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            child: Text(
              '${movieProvider.searchResults.length} sonuç bulundu',
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: movieProvider.searchResults.length,
              itemBuilder: (context, index) {
                final movie = movieProvider.searchResults[index];
                return MovieCard(
                  movie: movie,
                  onTap: () => _navigateToDetail(movie),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// API bağlantı hataları veya diğer hatalar için hata arayüzünü oluşturur.
  Widget _buildErrorWidget(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 80,
              color: AppTheme.errorColor,
            ),
            const SizedBox(height: 16),
            const Text(
              'Bir hata oluştu',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadMovies,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Tekrar Dene'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: AppTheme.largeRadius,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToDetail(MovieModel movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MovieDetailScreen(movie: movie),
      ),
    );
  }
}
