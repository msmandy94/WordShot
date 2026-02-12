import '../models/show.dart';

abstract class ShowRepository {
  Future<List<TvShow>> getAllShows();
  Future<TvShow?> getShowById(String id);
}
