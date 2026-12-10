import 'package:flutter/foundation.dart';

class OnboardingProvider extends ChangeNotifier {
  int _currentPage = 0;

  int get currentPage => _currentPage;

  void setPage(int page) {
    if (_currentPage == page) return;
    _currentPage = page;
    notifyListeners();
  }

  void nextPage(int pageCount) {
    if (_currentPage < pageCount - 1) {
      setPage(_currentPage + 1);
    }
  }
}