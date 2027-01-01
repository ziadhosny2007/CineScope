// domain/entities/media_item.dart
enum ListType {
  toWatch('to_watch'),
  watched('watched'),
  favorites('favorites');

  const ListType(this.path);
  final String path;
}

class MediaItem {
  const MediaItem({
    required this.id,
    required this.mediaType, // movie أو tv
    required this.title,
    required this.posterPath,
    required this.year,
    required this.genre,
    required this.rating,
  });

  final int id;
  final String mediaType, title, posterPath, year, genre;
  final double rating;

  String get docId => '${mediaType}_$id';
}