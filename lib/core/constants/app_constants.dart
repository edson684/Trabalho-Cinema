// lib/core/constants/app_constants.dart

class AppConstants {
  // ─── TMDB ────────────────────────────────────────────────────────────
  // Obtenha sua chave em: https://www.themoviedb.org/settings/api
  static const String tmdbApiKey = 'SUA_TMDB_API_KEY_AQUI';
  static const String tmdbBaseUrl = 'https://api.themoviedb.org/3';
  static const String tmdbImageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static const String tmdbImageOriginal = 'https://image.tmdb.org/t/p/original';
  static const String tmdbLanguage = 'pt-BR';

  // ─── App ─────────────────────────────────────────────────────────────
  static const String appName = 'CineApp';
  static const int moviesPerPage = 20;
}
