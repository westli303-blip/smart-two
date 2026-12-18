import 'package:flutter/material.dart';

import '../models/media_item.dart';
import '../services/tmdb_service.dart';
import '../widgets/media_card.dart';
import 'detail_screen.dart';
import 'downloads_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _service = TmdbService();
  late Future<Map<String, List<MediaItem>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<Map<String, List<MediaItem>>> _load() async {
    if (!_service.hasKey) return _demoData();
    final movies = await _service.popularMovies();
    final series = await _service.trendingSeries();
    return {'Filmes populares': movies, 'Séries em alta': series};
  }

  /// Dados de exemplo para quando não há chave do TMDB.
  Map<String, List<MediaItem>> _demoData() {
    List<MediaItem> make(String p) => List.generate(
          5,
          (i) => MediaItem(id: i, title: '$p ${i + 1}', overview: 'Exemplo'),
        );
    return {
      'Em Alta': make('Destaque'),
      'Animes': make('Anime'),
      'Séries': make('Série'),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart One'),
        backgroundColor: Colors.black,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.person), onPressed: () {}),
        ],
      ),
      body: FutureBuilder<Map<String, List<MediaItem>>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Erro ao carregar o catálogo.'),
                  TextButton(
                    onPressed: () => setState(() => _future = _load()),
                    child: const Text('Tentar de novo'),
                  ),
                ],
              ),
            );
          }
          final data = snap.data!;
          return ListView(
            children: data.entries.map((e) => _row(e.key, e.value)).toList(),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        onTap: (i) {
          if (i == 3) {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const DownloadsScreen()),
            );
          }
        },
        backgroundColor: Colors.black,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Filmes'),
          BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'Séries'),
          BottomNavigationBarItem(icon: Icon(Icons.download), label: 'Downloads'),
        ],
      ),
    );
  }

  Widget _row(String title, List<MediaItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            itemBuilder: (context, i) => MediaCard(
              item: items[i],
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => DetailScreen(item: items[i]),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
