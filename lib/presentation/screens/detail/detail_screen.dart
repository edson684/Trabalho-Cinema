// lib/presentation/screens/detail/detail_screen.dart

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/models/movie_detail_model.dart';
import '../../providers/movie_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../../data/models/movie_model.dart';

class DetailScreen extends StatefulWidget {
  final int movieId;
  const DetailScreen({super.key, required this.movieId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().loadDetail(widget.movieId);
      context.read<FavoritesProvider>().loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<MovieProvider>(
        builder: (_, provider, __) {
          if (provider.detailState == LoadState.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.detailState == LoadState.error ||
              provider.detail == null) {
            return Scaffold(
              appBar: AppBar(),
              body: const Center(child: Text('Erro ao carregar detalhes.')),
            );
          }
          return _DetailBody(detail: provider.detail!);
        },
      ),
    );
  }
}

class _DetailBody extends StatelessWidget {
  final MovieDetail detail;
  const _DetailBody({required this.detail});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // SliverAppBar com backdrop
        SliverAppBar(
          expandedHeight: 280,
          pinned: true,
          stretch: true,
          actions: [_FavoriteButton(detail: detail)],
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                detail.backdropPath != null
                    ? CachedNetworkImage(
                        imageUrl:
                            '${AppConstants.tmdbImageOriginal}${detail.backdropPath}',
                        fit: BoxFit.cover,
                      )
                    : Container(color: const Color(0xFF1A1A1A)),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.9),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // Poster + info básica
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: detail.posterPath != null
                        ? CachedNetworkImage(
                            imageUrl:
                                '${AppConstants.tmdbImageBaseUrl}${detail.posterPath}',
                            width: 110,
                            height: 165,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            width: 110,
                            height: 165,
                            color: const Color(0xFF242424),
                            child: const Icon(Icons.movie_outlined,
                                color: Colors.white24, size: 40)),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(detail.title,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.w800)),
                        if (detail.tagline != null &&
                            detail.tagline!.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text('"${detail.tagline}"',
                                style: TextStyle(
                                    color: Colors.white54,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 12)),
                          ),
                        const SizedBox(height: 10),
                        _InfoRow(
                            icon: Icons.calendar_today_outlined,
                            label: detail.year),
                        const SizedBox(height: 6),
                        _InfoRow(
                            icon: Icons.access_time_outlined,
                            label: detail.runtimeFormatted),
                        const SizedBox(height: 10),
                        RatingBarIndicator(
                          rating: detail.voteAverage / 2,
                          itemBuilder: (_, __) => const Icon(
                              Icons.star_rounded,
                              color: Color(0xFFFFC107)),
                          itemCount: 5,
                          itemSize: 18,
                        ),
                        const SizedBox(height: 4),
                        Text('${detail.rating} / 10  (${detail.voteCount} votos)',
                            style: TextStyle(
                                fontSize: 12, color: Colors.white54)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Gêneros
              if (detail.genres.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: detail.genres
                      .map((g) => Chip(label: Text(g.name)))
                      .toList(),
                ),
                const SizedBox(height: 20),
              ],

              // Sinopse
              const Text('Sinopse',
                  style: TextStyle(
                      fontSize: 17, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text(
                detail.overview.isNotEmpty
                    ? detail.overview
                    : 'Sinopse não disponível.',
                style: TextStyle(
                    color: Colors.white70, height: 1.6, fontSize: 14),
              ),
              const SizedBox(height: 24),

              // Elenco
              if (detail.cast.isNotEmpty) ...[
                const Text('Elenco Principal',
                    style: TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 140,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: detail.cast.length,
                    itemBuilder: (_, i) => _CastCard(member: detail.cast[i]),
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ]),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, size: 14, color: Colors.white38),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 13, color: Colors.white60)),
        ],
      );
}

class _CastCard extends StatelessWidget {
  final CastMember member;
  const _CastCard({required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: const Color(0xFF2A2A2A),
            backgroundImage: member.profilePath != null
                ? CachedNetworkImageProvider(
                    '${AppConstants.tmdbImageBaseUrl}${member.profilePath}')
                : null,
            child: member.profilePath == null
                ? const Icon(Icons.person_outline,
                    color: Colors.white38, size: 30)
                : null,
          ),
          const SizedBox(height: 6),
          Text(member.name,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          Text(member.character,
              maxLines: 1,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10, color: Colors.white38)),
        ],
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final MovieDetail detail;
  const _FavoriteButton({required this.detail});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (_, fav, __) {
        final isFav = fav.isFavorite(detail.id);
        return IconButton(
          icon: Icon(
            isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: isFav
                ? Theme.of(context).colorScheme.primary
                : Colors.white,
          ),
          onPressed: () {
            final movie = Movie(
              id: detail.id,
              title: detail.title,
              overview: detail.overview,
              posterPath: detail.posterPath,
              backdropPath: detail.backdropPath,
              voteAverage: detail.voteAverage,
              voteCount: detail.voteCount,
              releaseDate: detail.releaseDate,
              genreIds: detail.genres.map((g) => g.id).toList(),
              adult: false,
              originalLanguage: '',
            );
            fav.toggle(movie);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(isFav
                    ? 'Removido dos favoritos'
                    : 'Adicionado aos favoritos ❤️'),
                duration: const Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
        );
      },
    );
  }
}
