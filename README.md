# WordShot

A TikTok-style vocabulary learning app that teaches English through short movie and sitcom clips. Users discover new words in context from their favorite shows.

## Features (MVP)

- **TikTok-style Feed** - Vertical video feed with 10-15s clips
- **Netflix-style Onboarding** - Pick your favorite shows from a poster grid
- **Word Overlays** - Floating word bubbles that appear during clips
- **Word Hub** - Instagram music-icon style word discovery with definition, nuance slider, and related clips
- **Snap Quizzes** - Interstitial multiple-choice quizzes every 7 clips
- **Vault** - Save and review words with mastery progress per show
- **Gestures** - Double-tap to save, long-press for slow-motion + subtitles

## Tech Stack

- **Flutter** (iOS, Android, Web)
- **Riverpod** for state management
- **GoRouter** for navigation
- **video_player** + **chewie** for clip playback
- **Google Fonts** (Inter)
- Mock data for MVP (Supabase integration planned)

## Design

- Dark cinematic theme (primary `#000000`, secondary `#1A1A1A`)
- Neon Mint (`#2ECC71`) for success/saved states
- Electric Purple (`#BB86FC`) for word hub/discovery elements

## Getting Started

```bash
flutter pub get
flutter run
```

## Project Structure

```
lib/
  main.dart              # App entry point
  app.dart               # MaterialApp configuration
  core/
    theme/               # Colors, text styles, dark theme
    router/              # GoRouter navigation
    constants/           # App-wide constants
  data/
    mock/                # Mock shows, words, clips, relationships
    repositories/        # Repository implementations
  domain/
    models/              # Clip, Word, Show, UserProgress, etc.
    repositories/        # Abstract repository interfaces
  presentation/
    screens/
      splash/            # Animated splash screen
      onboarding/        # Show picker, skill level, loading
      feed/              # Main TikTok-style feed + bottom nav
      word_hub/          # Word details, nuance slider, related
      quiz/              # Snap quiz overlay
      vault/             # Saved words, mastery stats
    widgets/             # Reusable widgets (ClipPlayer, WordBubble, etc.)
    providers/           # Riverpod providers
```
