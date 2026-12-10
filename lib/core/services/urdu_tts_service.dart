import 'package:flutter_tts/flutter_tts.dart';

/// Device-native speech service. No recorded audio assets or network calls.
class UrduTtsService {
  UrduTtsService._();

  static final UrduTtsService instance = UrduTtsService._();

  static const String _urduLocale = 'ur-PK';
  final FlutterTts _tts = FlutterTts();
  bool _initialized = false;
  bool _urduAvailable = false;

  Future<bool> initialize() async {
    if (_initialized) return _urduAvailable;
    try {
      _urduAvailable = await _tts.isLanguageAvailable(_urduLocale) == true;
      if (_urduAvailable) {
        await _tts.setLanguage(_urduLocale);
        await _tts.setSpeechRate(0.42);
        await _tts.setPitch(1.0);
        await _tts.setVolume(1.0);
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
