// lib/data/services/tmdb_service.dart

import 'package:dio/dio.dart';
import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';
import '../../core/constants/app_constants.dart';

class TmdbService {
  late final Dio _dio;

  TmdbService() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.tmdbBaseUrl,
      queryParameters: {
        'api_key': AppConstants.tmdbApiKey,
        'language': AppConstants.tmdbLanguage,
      },
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));
  }

  // ─── Filmes populares ────────────────────────────────────────────────
  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    final res = await _dio.get('/movie/popular', queryParameters: {'page': page});
    return _parseMovieList(res.data);
  }

  // ─── Em cartaz ──────────────────────────────────────────────────────
  Future<List<Movie>> getNowPlayingMovies({int page = 1}) async {
    final res =
        await _dio.get('/movie/now_playing', queryParameters: {'page': page});
    return _parseMovieList(res.data);
  }

  // ─── Mais bem avaliados ──────────────────────────────────────────────
  Future<List<Movie>> getTopRatedMovies({int page = 1}) async {
    final res =
        await _dio.get('/movie/top_rated', queryParameters: {'page': page});
    return _parseMovieList(res.data);
  }

  // ─── Busca ───────────────────────────────────────────────────────────
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    if (query.trim().isEmpty) return [];
    final res = await _dio.get('/search/movie',
        queryParameters: {'query': query, 'page': page});
    return _parseMovieList(res.data);
  }

  // ─── Detalhe do filme ────────────────────────────────────────────────
  Future<MovieDetail> getMovieDetail(int id) async {
    final futures = await Future.wait([
      _dio.get('/movie/$id'),
      _dio.get('/movie/$id/credits'),
    ]);

    final detailData = futures[0].data as Map<String, dynamic>;
    final creditsData = futures[1].data as Map<String, dynamic>;

    final cast = (creditsData['cast'] as List<dynamic>?)
            ?.take(15)
            .map((e) => CastMember.fromJson(e))
            .toList() ??
        [];

    return MovieDetail.fromJson(detailData, cast: cast);
  }

  // ─── Helper ──────────────────────────────────────────────────────────
  List<Movie> _parseMovieList(dynamic data) {
    final results = data['results'] as List<dynamic>? ?? [];
    return results.map((e) => Movie.fromJson(e as Map<String, dynamic>)).toList();
  }
}
