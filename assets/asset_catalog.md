# Urdu Letters app assets

This collection uses the pastel 3D artwork selected from the supplied Urdu Qaida reference sheets. The source sheets are split into app-ready WebP files; character cutouts retain transparency.

## Characters
- `characters/boy_mascot.webp` — full-body boy with backpack and book
- `characters/girl_mascot.webp` — girl holding a book
- `characters/kids_reading_together.webp` — two children reading Urdu together
- `characters/girl_listening.webp` — girl wearing headphones

## Learning category cards
- `icons/learn_letters_card.webp`
- `icons/pronunciation_card.webp`
- `icons/writing_practice_card.webp`
- `icons/learning_games_card.webp`
- `icons/quiz_card.webp`
- `icons/progress_card.webp`
- `icons/pastel_3d_icon_sheet.webp` — additional reusable 3D icon reference sheet

## Learning object illustrations
- `illustrations/apple.webp`
- `illustrations/pomegranate.webp`
- `illustrations/lion.webp`
- `illustrations/kite.webp`
- `illustrations/airplane.webp`
- `illustrations/beach_ball.webp`

## UI atlases
- `ui/navigation_controls_atlas.webp` — playback, navigation, confirmation and settings controls
- `ui/bottom_navigation_atlas.webp` — home, learn, games, progress and profile navigation

## Flutter usage
All asset folders are registered in `pubspec.yaml`. Use the matching constants in `lib/core/constants/asset_paths.dart` to avoid hard-coded paths throughout the app.
