import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/data/models/movies_dto.dart';

abstract class HomeDataSourceInterface {
  Future<Result<MoviesDto>> getMoviesTrend();
}
