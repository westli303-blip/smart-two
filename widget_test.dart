import 'package:flutter_test/flutter_test.dart';
import 'package:smart_one/models/media_item.dart';

void main() {
  test('MediaItem.fromJson lê filme e série', () {
    final movie = MediaItem.fromJson({
      'id': 1,
      'title': 'Filme',
      'overview': 'x',
      'poster_path': '/a.jpg',
      'vote_average': 7,
    });
    expect(movie.title, 'Filme');
    expect(movie.posterUrl, contains('/a.jpg'));

    final tv = MediaItem.fromJson({'id': 2, 'name': 'Série'});
    expect(tv.title, 'Série');
    expect(tv.posterUrl, isNull);
  });
}
