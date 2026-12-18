import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

/// Baixa vídeos para a pasta privada do app (uso offline).
class DownloadService {
  final _dio = Dio();

  Future<Directory> _dir() async {
    final base = await getApplicationDocumentsDirectory();
    final d = Directory('${base.path}/downloads');
    if (!await d.exists()) await d.create(recursive: true);
    return d;
  }

  Future<String> download(
    String id,
    String audio,
    String url,
    void Function(double) onProgress,
  ) async {
    final dir = await _dir();
    final safe = audio.replaceAll(RegExp(r'[^A-Za-z0-9]'), '_');
    final path = '${dir.path}/${id}_$safe.mp4';
    await _dio.download(url, path, onReceiveProgress: (r, t) {
      if (t > 0) onProgress(r / t);
    });
    return path;
  }

  Future<List<File>> list() async {
    final dir = await _dir();
    return dir.listSync().whereType<File>().toList();
  }
}
