/// Item de catálogo (filme ou série) vindo do TMDB.
class MediaItem {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final double rating;

  const MediaItem({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.rating = 0,
  });

  /// URL completa da capa (ou null se não houver).
  String? get posterUrl =>
      posterPath == null ? null : 'https://image.tmdb.org/t/p/w342$posterPath';

  factory MediaItem.fromJson(Map<String, dynamic> json) {
    return MediaItem(
      id: json['id'] as int,
      title: (json['title'] ?? json['name'] ?? 'Sem título') as String,
      overview: (json['overview'] ?? '') as String,
      posterPath: json['poster_path'] as String?,
      rating: ((json['vote_average'] ?? 0) as num).toDouble(),
    );
  }
}
