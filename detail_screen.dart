import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../data/legal_catalog.dart';
import '../models/media_item.dart';
import '../services/download_service.dart';
import 'player_screen.dart';

class DetailScreen extends StatefulWidget {
  final MediaItem item;
  const DetailScreen({super.key, required this.item});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _downloads = DownloadService();
  late String _audio = sampleVideo.audios.keys.first;
  double? _progress;

  Future<void> _download() async {
    setState(() => _progress = 0);
    try {
      await _downloads.download(
        sampleVideo.id,
        _audio,
        sampleVideo.audios[_audio]!,
        (p) => setState(() => _progress = p),
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Download concluído')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Falha no download')));
    }
    if (mounted) setState(() => _progress = null);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return Scaffold(
      appBar: AppBar(title: Text(item.title), backgroundColor: Colors.black),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (item.posterUrl != null)
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                    imageUrl: item.posterUrl!, height: 260),
              ),
            ),
          const SizedBox(height: 16),
          Text('Nota: ${item.rating.toStringAsFixed(1)}'),
          const SizedBox(height: 8),
          Text(item.overview.isEmpty ? 'Sem sinopse.' : item.overview),
          const SizedBox(height: 16),
          DropdownButton<String>(
            value: _audio,
            isExpanded: true,
            items: sampleVideo.audios.keys
                .map((a) => DropdownMenuItem(value: a, child: Text('Áudio: $a')))
                .toList(),
            onChanged: (v) => setState(() => _audio = v!),
          ),
          const SizedBox(height: 8),
          FilledButton.icon(
            icon: const Icon(Icons.play_arrow),
            label: const Text('Assistir'),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => PlayerScreen(
                title: item.title,
                videoUrl: sampleVideo.audios[_audio]!,
              ),
            )),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            icon: const Icon(Icons.download),
            label: Text(_progress == null
                ? 'Baixar'
                : 'Baixando ${(_progress! * 100).toStringAsFixed(0)}%'),
            onPressed: _progress == null ? _download : null,
          ),
        ],
      ),
    );
  }
}
