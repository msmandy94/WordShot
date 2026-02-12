import '../../domain/models/clip.dart';

// Using public domain / sample video URLs for MVP mock data
const _sampleVideoUrl =
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4';
const _sampleVideoUrl2 =
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4';
const _sampleVideoUrl3 =
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4';
const _sampleVideoUrl4 =
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4';

final List<Clip> mockClips = [
  // Friends clips
  Clip(
    id: 'clip_1',
    videoUrl: _sampleVideoUrl,
    showId: 'show_friends',
    targetWordId: 'w_sarcastic',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 12),
    subtitleText:
        "Could I BE any more sarcastic? I don't think so, but hey, that's my thing.",
    characterName: 'Chandler Bing',
    seasonNumber: 3,
    episodeNumber: 14,
  ),
  Clip(
    id: 'clip_2',
    videoUrl: _sampleVideoUrl2,
    showId: 'show_friends',
    targetWordId: 'w_lobster',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 10),
    subtitleText: "She's your lobster! It's a known fact that lobsters mate for life.",
    characterName: 'Phoebe Buffay',
    seasonNumber: 2,
    episodeNumber: 14,
  ),
  Clip(
    id: 'clip_3',
    videoUrl: _sampleVideoUrl3,
    showId: 'show_friends',
    targetWordId: 'w_unagi',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 11),
    subtitleText:
        'Unagi is a state of total awareness. Only by achieving true unagi can you be prepared for any danger.',
    characterName: 'Ross Geller',
    seasonNumber: 6,
    episodeNumber: 17,
  ),
  // The Office clips
  Clip(
    id: 'clip_4',
    videoUrl: _sampleVideoUrl4,
    showId: 'show_office',
    targetWordId: 'w_cringe',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 13),
    subtitleText:
        "That's what she said! ...okay even I'll cringe at that one.",
    characterName: 'Michael Scott',
    seasonNumber: 2,
    episodeNumber: 1,
  ),
  Clip(
    id: 'clip_5',
    videoUrl: _sampleVideoUrl,
    showId: 'show_office',
    targetWordId: 'w_deadline',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 10),
    subtitleText:
        'I love deadlines. I love the whooshing noise they make as they go by.',
    characterName: 'Michael Scott',
    seasonNumber: 4,
    episodeNumber: 7,
  ),
  Clip(
    id: 'clip_6',
    videoUrl: _sampleVideoUrl2,
    showId: 'show_office',
    targetWordId: 'w_negotiate',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 12),
    subtitleText:
        "Never, ever negotiate. You wouldn't negotiate with a bear, would you?",
    characterName: 'Dwight Schrute',
    seasonNumber: 5,
    episodeNumber: 12,
  ),
  // Suits clips
  Clip(
    id: 'clip_7',
    videoUrl: _sampleVideoUrl3,
    showId: 'show_suits',
    targetWordId: 'w_leverage',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 11),
    subtitleText:
        "That's all the leverage we need. When you have leverage, you hold all the cards.",
    characterName: 'Harvey Specter',
    seasonNumber: 1,
    episodeNumber: 5,
  ),
  Clip(
    id: 'clip_8',
    videoUrl: _sampleVideoUrl4,
    showId: 'show_suits',
    targetWordId: 'w_deposition',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 10),
    subtitleText:
        "Schedule the deposition for tomorrow. We need every advantage we can get.",
    characterName: 'Jessica Pearson',
    seasonNumber: 2,
    episodeNumber: 3,
  ),
  Clip(
    id: 'clip_9',
    videoUrl: _sampleVideoUrl,
    showId: 'show_suits',
    targetWordId: 'w_bluff',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 12),
    subtitleText:
        "You're bluffing, and we both know it. The question is whether the jury does too.",
    characterName: 'Mike Ross',
    seasonNumber: 3,
    episodeNumber: 8,
  ),
  // Brooklyn Nine-Nine clips
  Clip(
    id: 'clip_10',
    videoUrl: _sampleVideoUrl2,
    showId: 'show_b99',
    targetWordId: 'w_perp',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 10),
    subtitleText:
        "The perp fled on foot heading west. I love chasing perps. It's the best part of the job.",
    characterName: 'Jake Peralta',
    seasonNumber: 1,
    episodeNumber: 1,
  ),
  Clip(
    id: 'clip_11',
    videoUrl: _sampleVideoUrl3,
    showId: 'show_b99',
    targetWordId: 'w_meticulous',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 11),
    subtitleText:
        'I am meticulous about everything. Especially binder organization.',
    characterName: 'Captain Holt',
    seasonNumber: 2,
    episodeNumber: 5,
  ),
  Clip(
    id: 'clip_12',
    videoUrl: _sampleVideoUrl4,
    showId: 'show_b99',
    targetWordId: 'w_heist',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 13),
    subtitleText:
        'The Halloween Heist is the most important event of the year. Everything else is irrelevant.',
    characterName: 'Jake Peralta',
    seasonNumber: 3,
    episodeNumber: 5,
  ),
  // Cross-show vocabulary
  Clip(
    id: 'clip_13',
    videoUrl: _sampleVideoUrl,
    showId: 'show_breaking_bad',
    targetWordId: 'w_volatile',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 12),
    subtitleText:
        'This compound is highly volatile. One wrong move and everything goes up.',
    characterName: 'Walter White',
    seasonNumber: 1,
    episodeNumber: 6,
  ),
  Clip(
    id: 'clip_14',
    videoUrl: _sampleVideoUrl2,
    showId: 'show_breaking_bad',
    targetWordId: 'w_empire',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 10),
    subtitleText:
        'I am not in danger, Skyler. I AM the danger. This is my empire.',
    characterName: 'Walter White',
    seasonNumber: 5,
    episodeNumber: 6,
  ),
  Clip(
    id: 'clip_15',
    videoUrl: _sampleVideoUrl3,
    showId: 'show_got',
    targetWordId: 'w_betrayal',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 11),
    subtitleText:
        'This betrayal will not go unanswered. The North remembers.',
    characterName: 'Arya Stark',
    seasonNumber: 7,
    episodeNumber: 1,
  ),
  Clip(
    id: 'clip_16',
    videoUrl: _sampleVideoUrl4,
    showId: 'show_got',
    targetWordId: 'w_inevitable',
    timestampStart: const Duration(seconds: 0),
    timestampEnd: const Duration(seconds: 12),
    subtitleText:
        'Winter is coming. It is inevitable, and we must be prepared.',
    characterName: 'Ned Stark',
    seasonNumber: 1,
    episodeNumber: 1,
  ),
];
