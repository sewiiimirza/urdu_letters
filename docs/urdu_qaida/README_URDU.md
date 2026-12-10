# Little Learners — Urdu Qaida Verified 3D Asset Pack

یہ پیک اردو قاعدہ کے 39 learning entries، ان کے الگ illustration assets اور labeled flashcards پر مشتمل ہے۔ نونِ غنہ اور دو چشمی ھ کو الگ teaching lessons کے طور پر شامل کیا گیا ہے؛ بعض نصابی حوالوں میں انہیں بنیادی حروف کے بجائے اضافی/مرکب صورتیں شمار کیا جاتا ہے۔

## Important letter distinctions
- ح = بڑی ح / حائے حطّی
- ہ = چھوٹی ہ
- ھ = دو چشمی ھ؛ اسے بھ، پھ، تھ، جھ، چھ، ڈھ، کھ، گھ جیسی مرکب آوازوں میں سکھائیں۔
- ء = ہمزہ؛ مثال: چائے
- ی = چھوٹی یے؛ مثال: یاک
- ے = بڑی یے؛ مثال: بچے
- ں = نونِ غنہ؛ مثال: کنواں
- ز اور ژ الگ حروف ہیں: ز = زیور، ژ = ژالہ

## Folder layout
- `assets/urdu_alphabet/` — 40 image files (39 learning entries کے لیے، ایک اضافی image file سمیت)
- `assets/urdu_alphabet_cards/` — 39 labeled flashcards
- `assets/combined_sounds/` — آٹھ دو چشمی ھ combinations
- `assets/combined_sounds_cards/` — matching combination cards
- `assets/supplementary_forms/` — آ / الف مدّہ example آم
- `urdu_alphabet_map.csv` — 39-entry letter map
- `combined_sounds_map.csv` — combination map
- `supplementary_forms_map.csv` — آ، ؤ، ئ supplementary forms
- `lib/core/constants/urdu_qaida_asset_paths.dart` — Flutter asset constants

## Flutter assets
The five asset directories are registered in the root `pubspec.yaml`. After adding or changing assets, run `flutter pub get`.

## Teaching note
Do not teach `ھ` as an independent starting letter. Teach it in combinations, e.g. `بھ` in `بھالو` and `ڈھ` in `ڈھول`. Also, `ڑ` and `ں` do not normally begin Urdu words, so examples show them in their normal word positions.

`ؤ` is واو پر ہمزہ (e.g. گاؤں), and `ئ` is ہمزہ والی یے (e.g. آئینہ); these are spelling forms, not separate base lessons in the 39-letter sequence. `آ` is shown separately as الف مدّہ with example آم.
