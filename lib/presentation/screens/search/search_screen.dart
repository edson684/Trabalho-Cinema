// lib/presentation/screens/search/search_screen.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/movie_provider.dart';
import '../../widgets/movie_card.dart';
import '../detail/detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar Filmes'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Digite o nome do filme...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _controller.clear();
                          context.read<MovieProvider>().clearSearch();
                        },
                      )
                    : null,
              ),
              onChanged: (v) {
                setState(() {});
                context.read<MovieProvider>().search(v);
              },
            ),
          ),
        ),
      ),
      body: Consumer<MovieProvider>(
        builder: (_, provider, __) {
          if (provider.searchState == LoadState.idle) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.search_rounded, size: 72, color: Colors.white12),
                  const SizedBox(height: 12),
                  Text('Pesquise por filmes',
                      style: TextStyle(color: Colors.white38)),
                ],
              ),
            );
          }
          if (provider.searchState == LoadState.loading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.searchResults.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.movie_outlined, size: 72, color: Colors.white12),
                  const SizedBox(height: 12),
                  Text('Nenhum filme encontrado',
                      style: TextStyle(color: Colors.white38)),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.52,
            ),
            itemCount: provider.searchResults.length,
            itemBuilder: (_, i) {
              final movie = provider.searchResults[i];
              return MovieCard(
                movie: movie,
                width: double.infinity,
                height: double.infinity,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => DetailScreen(movieId: movie.id)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
