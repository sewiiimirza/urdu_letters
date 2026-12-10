import 'package:flutter_tts/flutter_tts.dart';

/// Device-native speech service. No recorded audio assets or network calls.
class UrduTtsService {
  UrduTtsService._();

  static final UrduTtsService instance = UrduTtsService._();

  static const String _preferredLocale = 'ur-PK';
  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;
  bool _urduAvailable = false;

  Future<bool> initialize() async {
    if (_initialized) return _urduAvailable;

    try {
      final languages = await _tts.getLanguages;
      final availableLocales = languages
          .whereType<String>()
          .where((locale) => locale.toLowerCase().startsWith('ur'))
          .toList();

      String? selectedLocale;
      for (final locale in availableLocales) {
        if (locale.toLowerCase() == _preferredLocale.toLowerCase()) {
          selectedLocale = locale;
          break;
        }
      }
      selectedLocale ??=
          availableLocales.isEmpty ? null : availableLocales.first;

      if (selectedLocale != null &&
          await _tts.isLanguageAvailable(selectedLocale) == true) {
        await _tts.setLanguage(selectedLocale);
        await _tts.setSpeechRate(0.42);
        await _tts.setPitch(1.0);
        await _tts.setVolume(1.0);
        _urduAvailable = true;
      }
    } catch (_) {
      _urduAvailable = false;
    }

    _initialized = true;
    return _urduAvailable;
  }

  Future<bool> speak(String text) async {
    if (text.trim().isEmpty || !await initialize()) return false;

    try {
      await _tts.stop();
      final result = await _tts.speak(text);
      return result == 1;
    } catch (_) {
      return false;
    }
  }

  Future<void> stop() => _tts.stop();
}
