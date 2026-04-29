// lib/presentation/providers/movie_provider.dart

import 'package:flutter/material.dart';
import '../../data/models/movie_model.dart';
import '../../data/models/movie_detail_model.dart';
import '../../data/repositories/movie_repository.dart';

enum LoadState { idle, loading, loaded, error }

class MovieProvider extends ChangeNotifier {
  final MovieRepository _repo;

  MovieProvider(this._repo);

  // ─── Home ────────────────────────────────────────────────────────────
  List<Movie> _popular = [];
  List<Movie> _nowPlaying = [];
  List<Movie> _topRated = [];
  LoadState _homeState = LoadState.idle;
  String? _homeError;

  List<Movie> get popular => _popular;
  List<Movie> get nowPlaying => _nowPlaying;
  List<Movie> get topRated => _topRated;
  LoadState get homeState => _homeState;
  String? get homeError => _homeError;

  Future<void> loadHome() async {
    if (_homeState == LoadState.loading) return;
    _homeState = LoadState.loading;
    _homeError = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        _repo.getPopularMovies(),
        _repo.getNowPlayingMovies(),
        _repo.getTopRatedMovies(),
      ]);
      _popular = results[0];
      _nowPlaying = results[1];
      _topRated = results[2];
      _homeState = LoadState.loaded;
    } catch (e) {
      _homeState = LoadState.error;
      _homeError = 'Falha ao carregar filmes. Verifique sua conexão.';
    }
    notifyListeners();
  }

  // ─── Search ──────────────────────────────────────────────────────────
  List<Movie> _searchResults = [];
  LoadState _searchState = LoadState.idle;
  String _lastQuery = '';

  List<Movie> get searchResults => _searchResults;
  LoadState get searchState => _searchState;

  Future<void> search(String query) async {
    if (query == _lastQuery) return;
    _lastQuery = query;
    if (query.trim().isEmpty) {
      _searchResults = [];
      _searchState = LoadState.idle;
      notifyListeners();
      return;
    }
    _searchState = LoadState.loading;
    notifyListeners();
    try {
      _searchResults = await _repo.searchMovies(query);
      _searchState = LoadState.loaded;
    } catch (e) {
      _searchState = LoadState.error;
    }
    notifyListeners();
  }

  void clearSearch() {
    _searchResults = [];
    _searchState = LoadState.idle;
    _lastQuery = '';
    notifyListeners();
  }

  // ─── Detail ──────────────────────────────────────────────────────────
  MovieDetail? _detail;
  LoadState _detailState = LoadState.idle;

  MovieDetail? get detail => _detail;
  LoadState get detailState => _detailState;

  Future<void> loadDetail(int id) async {
    _detail = null;
    _detailState = LoadState.loading;
    notifyListeners();
    try {
      _detail = await _repo.getMovieDetail(id);
      _detailState = LoadState.loaded;
    } catch (e) {
      _detailState = LoadState.error;
    }
    notifyListeners();
  }
}
