// lib/data/repositories/movie_repository.dart

import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';
import '../services/tmdb_service.dart';

class MovieRepository {
  final TmdbService _service;
  MovieRepository(this._service);

  Future<List<Movie>> getPopularMovies({int page = 1}) =>
      _service.getPopularMovies(page: page);

  Future<List<Movie>> getNowPlayingMovies({int page = 1}) =>
      _service.getNowPlayingMovies(page: page);

  Future<List<Movie>> getTopRatedMovies({int page = 1}) =>
      _service.getTopRatedMovies(page: page);

  Future<List<Movie>> searchMovies(String query, {int page = 1}) =>
      _service.searchMovies(query, page: page);

  Future<MovieDetail> getMovieDetail(int id) => _service.getMovieDetail(id);
}
