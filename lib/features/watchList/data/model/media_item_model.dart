import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';

class MediaItemModel extends MediaItem {
  const MediaItemModel({
    required super.id,
    required super.mediaType,
    required super.title,
    required super.posterPath,
    required super.year,
    required super.genre,
    required super.rating,
  });

  factory MediaItemModel.fromEntity(MediaItem e) => MediaItemModel(
        id: e.id,
        mediaType: e.mediaType,
        title: e.title,
        posterPath: e.posterPath,
        year: e.year,
        genre: e.genre,
        rating: e.rating,
      );

  factory MediaItemModel.fromMap(Map<String, dynamic> map) => MediaItemModel(
        id: map['id'],
        mediaType: map['mediaType'],
        title: map['title'],
        posterPath: map['posterPath'],
        year: map['year'],
        genre: map['genre'],
        rating: (map['rating'] as num).toDouble(),
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'mediaType': mediaType,
        'title': title,
        'posterPath': posterPath,
        'year': year,
        'genre': genre,
        'rating': rating,
      };
}