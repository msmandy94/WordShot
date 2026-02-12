import '../../domain/models/show.dart';
import '../../domain/repositories/show_repository.dart';
import '../mock/mock_shows.dart';

class MockShowRepository implements ShowRepository {
  @override
  Future<List<TvShow>> getAllShows() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return mockShows;
  }

  @override
  Future<TvShow?> getShowById(String id) async {
    return mockShows.where((s) => s.id == id).firstOrNull;
  }
}
