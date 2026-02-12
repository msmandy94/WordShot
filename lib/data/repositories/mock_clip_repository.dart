import '../../domain/models/clip.dart';
import '../../domain/repositories/clip_repository.dart';
import '../mock/mock_clips.dart';

class MockClipRepository implements ClipRepository {
  @override
  Future<List<Clip>> getClipsForFeed(
      {List<String>? showIds, String? cefrLevel}) async {
    await Future.delayed(const Duration(milliseconds: 200));
    var clips = List<Clip>.from(mockClips);
    if (showIds != null && showIds.isNotEmpty) {
      clips = clips.where((c) => showIds.contains(c.showId)).toList();
    }
    clips.shuffle();
    return clips;
  }

  @override
  Future<List<Clip>> getClipsByWord(String wordId) async {
    return mockClips.where((c) => c.targetWordId == wordId).toList();
  }

  @override
  Future<List<Clip>> getClipsByShow(String showId) async {
    return mockClips.where((c) => c.showId == showId).toList();
  }

  @override
  Future<Clip?> getClipById(String id) async {
    return mockClips.where((c) => c.id == id).firstOrNull;
  }
}
