// lib/data/models/movie_detail_model.dart

class Genre {
  final int id;
  final String name;
  Genre({required this.id, required this.name});
  factory Genre.fromJson(Map<String, dynamic> j) =>
      Genre(id: j['id'], name: j['name']);
}

class CastMember {
  final int id;
  final String name;
  final String character;
  final String? profilePath;

  CastMember({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
  });

  factory CastMember.fromJson(Map<String, dynamic> j) => CastMember(
        id: j['id'],
        name: j['name'] ?? '',
        character: j['character'] ?? '',
        profilePath: j['profile_path'],
      );
}

class MovieDetail {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final int voteCount;
  final String? releaseDate;
  final int? runtime;
  final List<Genre> genres;
  final String? tagline;
  final List<CastMember> cast;
  final String? originalTitle;

  const MovieDetail({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    required this.voteCount,
    this.releaseDate,
    this.runtime,
    required this.genres,
    this.tagline,
    required this.cast,
    this.originalTitle,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> j,
      {List<CastMember> cast = const []}) =>
      MovieDetail(
        id: j['id'],
        title: j['title'] ?? '',
        overview: j['overview'] ?? '',
        posterPath: j['poster_path'],
        backdropPath: j['backdrop_path'],
        voteAverage: (j['vote_average'] as num?)?.toDouble() ?? 0.0,
        voteCount: j['vote_count'] ?? 0,
        releaseDate: j['release_date'],
        runtime: j['runtime'],
        genres: (j['genres'] as List<dynamic>?)
                ?.map((e) => Genre.fromJson(e))
                .toList() ??
            [],
        tagline: j['tagline'],
        cast: cast,
        originalTitle: j['original_title'],
      );

  String get year => releaseDate != null && releaseDate!.length >= 4
      ? releaseDate!.substring(0, 4)
      : '—';

  String get rating => voteAverage.toStringAsFixed(1);

  String get runtimeFormatted {
    if (runtime == null) return '—';
    final h = runtime! ~/ 60;
    final m = runtime! % 60;
    return h > 0 ? '${h}h ${m}min' : '${m}min';
  }
}
