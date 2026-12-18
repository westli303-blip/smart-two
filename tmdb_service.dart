import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../models/media_item.dart';

/// Acesso à API do TMDB (apenas metadados: capas, sinopse, nota).
class TmdbService {
  TmdbService()
      : _dio = Dio(
          BaseOptions(
            baseUrl: 'https://api.themoviedb.org/3',
            connectTimeout: const Duration(seconds: 10),
            receiveTimeout: const Duration(seconds: 10),
          ),
        );

  final Dio _dio;

  String get _apiKey =>
      dotenv.isInitialized ? (dotenv.env['TMDB_API_KEY'] ?? '') : '';

  /// True quando existe uma chave válida configurada no .env.
  bool get hasKey => _apiKey.isNotEmpty && _apiKey != 'coloque_sua_chave_aqui';

  Future<List<MediaItem>> _get(String path, [Map<String, dynamic>? q]) async {
    final res = await _dio.get(
      path,
      queryParameters: {'api_key': _apiKey, 'language': 'pt-BR', ...?q},
    );
    final results = (res.data['results'] as List).cast<Map<String, dynamic>>();
    return results.map(MediaItem.fromJson).toList();
  }

  Future<List<MediaItem>> popularMovies() => _get('/movie/popular');
  Future<List<MediaItem>> trendingSeries() => _get('/trending/tv/week');
  Future<List<MediaItem>> search(String query) =>
      _get('/search/multi', {'query': query});
}
