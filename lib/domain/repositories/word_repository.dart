import '../models/word.dart';
import '../models/word_relationship.dart';

abstract class WordRepository {
  Future<List<Word>> getAllWords();
  Future<Word?> getWordById(String id);
  Future<List<Word>> getRelatedWords(String wordId);
  Future<List<WordRelationship>> getWordRelationships(String wordId);
}
