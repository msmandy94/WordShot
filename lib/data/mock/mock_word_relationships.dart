import '../../domain/models/word_relationship.dart';

final List<WordRelationship> mockWordRelationships = [
  // sarcastic <-> cringe (both involve awkwardness)
  const WordRelationship(
    wordAId: 'w_sarcastic',
    wordBId: 'w_cringe',
    similarityScore: 0.65,
  ),
  // sarcastic <-> subtle
  const WordRelationship(
    wordAId: 'w_sarcastic',
    wordBId: 'w_subtle',
    similarityScore: 0.72,
  ),
  // leverage <-> negotiate
  const WordRelationship(
    wordAId: 'w_leverage',
    wordBId: 'w_negotiate',
    similarityScore: 0.85,
  ),
  // leverage <-> bluff
  const WordRelationship(
    wordAId: 'w_leverage',
    wordBId: 'w_bluff',
    similarityScore: 0.78,
  ),
  // volatile <-> resilient (opposite spectrum)
  const WordRelationship(
    wordAId: 'w_volatile',
    wordBId: 'w_resilient',
    similarityScore: 0.55,
  ),
  // audacity <-> bluff
  const WordRelationship(
    wordAId: 'w_audacity',
    wordBId: 'w_bluff',
    similarityScore: 0.82,
  ),
  // betrayal <-> leverage (trust dynamics)
  const WordRelationship(
    wordAId: 'w_betrayal',
    wordBId: 'w_leverage',
    similarityScore: 0.60,
  ),
  // eloquent <-> negotiate
  const WordRelationship(
    wordAId: 'w_eloquent',
    wordBId: 'w_negotiate',
    similarityScore: 0.75,
  ),
  // empire <-> audacity
  const WordRelationship(
    wordAId: 'w_empire',
    wordBId: 'w_audacity',
    similarityScore: 0.70,
  ),
  // inevitable <-> resilient
  const WordRelationship(
    wordAId: 'w_inevitable',
    wordBId: 'w_resilient',
    similarityScore: 0.68,
  ),
  // meticulous <-> subtle
  const WordRelationship(
    wordAId: 'w_meticulous',
    wordBId: 'w_subtle',
    similarityScore: 0.83,
  ),
  // heist <-> perp
  const WordRelationship(
    wordAId: 'w_heist',
    wordBId: 'w_perp',
    similarityScore: 0.88,
  ),
  // deposition <-> negotiate
  const WordRelationship(
    wordAId: 'w_deposition',
    wordBId: 'w_negotiate',
    similarityScore: 0.90,
  ),
];
