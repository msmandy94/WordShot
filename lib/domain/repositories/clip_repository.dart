import '../models/clip.dart';

abstract class ClipRepository {
  Future<List<Clip>> getClipsForFeed({List<String>? showIds, String? cefrLevel});
  Future<List<Clip>> getClipsByWord(String wordId);
  Future<List<Clip>> getClipsByShow(String showId);
  Future<Clip?> getClipById(String id);
}
