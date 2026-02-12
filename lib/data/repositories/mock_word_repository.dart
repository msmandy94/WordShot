import '../../domain/models/word.dart';
import '../../domain/models/word_relationship.dart';
import '../../domain/repositories/word_repository.dart';
import '../mock/mock_words.dart';
import '../mock/mock_word_relationships.dart';

class MockWordRepository implements WordRepository {
  @override
  Future<List<Word>> getAllWords() async {
    return mockWords;
  }

  @override
  Future<Word?> getWordById(String id) async {
    return mockWords.where((w) => w.id == id).firstOrNull;
  }

  @override
  Future<List<Word>> getRelatedWords(String wordId) async {
    final relationships = mockWordRelationships
        .where((r) => r.wordAId == wordId || r.wordBId == wordId)
        .toList();

    final relatedIds = relationships.map((r) {
      return r.wordAId == wordId ? r.wordBId : r.wordAId;
    }).toSet();

    return mockWords.where((w) => relatedIds.contains(w.id)).toList();
  }

  @override
  Future<List<WordRelationship>> getWordRelationships(String wordId) async {
    return mockWordRelationships
        .where((r) => r.wordAId == wordId || r.wordBId == wordId)
        .toList();
  }
}
