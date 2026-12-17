
import 'package:flutter/foundation.dart';

class LanguageController extends ChangeNotifier {
  String _language = 'ar';

  String get language => _language;

  void changeLanguage(String newLanguage) {
    if (newLanguage != 'ar' && newLanguage != 'fr') {
      return;
    }

    if (_language == newLanguage) return;

    _language = newLanguage;
    notifyListeners();
  }

  bool get isArabic => _language == 'ar';
}
