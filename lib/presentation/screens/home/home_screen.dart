// lib/presentation/screens/home/home_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/movie_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/movie_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/featured_banner.dart';
import '../detail/detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieProvider>().loadHome();
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.movie_filter_rounded,
                color: Theme.of(context).colorScheme.primary, size: 26),
            const SizedBox(width: 8),
            const Text('CineApp'),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.person_outline),
            onSelected: (v) {
              if (v == 'logout') auth.signOut();
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'info',
                enabled: false,
                child: Text(
                  auth.user?.email ?? '',
                  style:
                      const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ),
              const PopupMenuItem(
                  value: 'logout',
                  child: Row(children: [
                    Icon(Icons.logout, size: 18),
                    SizedBox(width: 8),
                    Text('Sair'),
                  ])),
            ],
          ),
        ],
      ),
      body: Consumer<MovieProvider>(
        builder: (_, provider, __) {
          if (provider.homeState == LoadState.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.homeState == LoadState.error) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.wifi_off_rounded,
                      size: 64, color: Colors.white24),
                  const SizedBox(height: 16),
                  Text(provider.homeError ?? 'Erro ao carregar',
                      style: TextStyle(color: Colors.white54)),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: provider.loadHome,
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              context.read<MovieProvider>()
                ..clearSearch();
              await context.read<MovieProvider>().loadHome();
            },
            child: ListView(
              children: [
                // Featured banner (primeiro popular)
                if (provider.popular.isNotEmpty)
                  FeaturedBanner(
                    movie: provider.popular.first,
                    onTap: () => _goToDetail(context, provider.popular.first.id),
                  ),

                // Em cartaz
                SectionHeader(title: '🎬 Em Cartaz'),
                _HorizontalList(
                  movies: provider.nowPlaying,
                  onTap: (id) => _goToDetail(context, id),
                ),

                // Populares
                SectionHeader(title: '🔥 Populares'),
                _HorizontalList(
                  movies: provider.popular,
                  onTap: (id) => _goToDetail(context, id),
                ),

                // Mais bem avaliados
                SectionHeader(title: '⭐ Mais Bem Avaliados'),
                _HorizontalList(
                  movies: provider.topRated,
                  onTap: (id) => _goToDetail(context, id),
                ),

                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }

  void _goToDetail(BuildContext context, int id) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => DetailScreen(movieId: id)));
  }
}

class _HorizontalList extends StatelessWidget {
  final List movies;
  final void Function(int id) onTap;

  const _HorizontalList({required this.movies, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox(height: 210);
    return SizedBox(
      height: 245,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: movies.length,
        itemBuilder: (_, i) => Padding(
          padding: const EdgeInsets.only(right: 12),
          child: MovieCard(
            movie: movies[i],
            onTap: () => onTap(movies[i].id),
          ),
        ),
      ),
    );
  }
}
