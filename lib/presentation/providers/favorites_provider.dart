// lib/presentation/providers/favorites_provider.dart

import 'package:flutter/material.dart';
import '../../data/models/movie_model.dart';
import '../../data/repositories/favorites_repository.dart';

class FavoritesProvider extends ChangeNotifier {
  final FavoritesRepository _repo;

  List<Movie> _favorites = [];
  bool _loaded = false;

  FavoritesProvider(this._repo);

  List<Movie> get favorites => _favorites;

  Future<void> loadFavorites() async {
    if (_loaded) return;
    _favorites = await _repo.getFavorites();
    _loaded = true;
    notifyListeners();
  }

  bool isFavorite(int id) => _favorites.any((m) => m.id == id);

  Future<void> toggle(Movie movie) async {
    if (isFavorite(movie.id)) {
      await _repo.removeFavorite(movie.id);
      _favorites.removeWhere((m) => m.id == movie.id);
    } else {
      await _repo.addFavorite(movie);
      _favorites.add(movie);
    }
    notifyListeners();
  }
}
