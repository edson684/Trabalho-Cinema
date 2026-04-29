// lib/data/repositories/favorites_repository.dart

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie_model.dart';

class FavoritesRepository {
  static const String _key = 'favorites';

  Future<List<Movie>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((e) => Movie.fromJson(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  Future<void> addFavorite(Movie movie) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    final ids = raw.map((e) {
      final m = jsonDecode(e) as Map<String, dynamic>;
      return m['id'] as int;
    }).toList();
    if (!ids.contains(movie.id)) {
      raw.add(jsonEncode(movie.toJson()));
      await prefs.setStringList(_key, raw);
    }
  }

  Future<void> removeFavorite(int movieId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    raw.removeWhere((e) {
      final m = jsonDecode(e) as Map<String, dynamic>;
      return m['id'] == movieId;
    });
    await prefs.setStringList(_key, raw);
  }

  Future<bool> isFavorite(int movieId) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw.any((e) {
      final m = jsonDecode(e) as Map<String, dynamic>;
      return m['id'] == movieId;
    });
  }
}
