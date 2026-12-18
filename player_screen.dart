import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// Toca URL ou arquivo local (caminho começando com "/").
/// Use apenas vídeos que você tem direito de distribuir.
class PlayerScreen extends StatefulWidget {
  final String title;
  final String videoUrl;

  const PlayerScreen({
    super.key,
    required this.title,
    this.videoUrl =
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
  });

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late final VideoPlayerController _video;
  ChewieController? _chewie;
  bool _error = false;

  @override
  void initState() {
    super.initState();
    _video = widget.videoUrl.startsWith('/')
        ? VideoPlayerController.file(File(widget.videoUrl))
        : VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
    _video.initialize().then((_) {
      if (!mounted) return;
      setState(() {
        _chewie = ChewieController(
          videoPlayerController: _video,
          autoPlay: true,
          aspectRatio: _video.value.aspectRatio,
        );
      });
    }).catchError((_) {
      if (mounted) setState(() => _error = true);
    });
  }

  @override
  void dispose() {
    _chewie?.dispose();
    _video.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title), backgroundColor: Colors.black),
      body: Center(
        child: _error
            ? const Text('Não foi possível reproduzir o vídeo.')
            : _chewie == null
                ? const CircularProgressIndicator()
                : Chewie(controller: _chewie!),
      ),
    );
  }
}
