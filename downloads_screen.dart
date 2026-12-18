import 'dart:io';

import 'package:flutter/material.dart';

import '../services/download_service.dart';
import 'player_screen.dart';

class DownloadsScreen extends StatefulWidget {
  const DownloadsScreen({super.key});

  @override
  State<DownloadsScreen> createState() => _DownloadsScreenState();
}

class _DownloadsScreenState extends State<DownloadsScreen> {
  final _service = DownloadService();
  late Future<List<File>> _files = _service.list();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Downloads'), backgroundColor: Colors.black),
      body: FutureBuilder<List<File>>(
        future: _files,
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final files = snap.data!;
          if (files.isEmpty) {
            return const Center(child: Text('Nenhum download ainda.'));
          }
          return ListView(
            children: files.map((f) {
              final name = f.path.split('/').last;
              return ListTile(
                leading: const Icon(Icons.movie),
                title: Text(name),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => PlayerScreen(title: name, videoUrl: f.path),
                )),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    await f.delete();
                    setState(() => _files = _service.list());
                  },
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
