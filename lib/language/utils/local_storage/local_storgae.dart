
import 'package:get_storage/get_storage.dart';
import 'dart:ui';

class LocalStorage {
  var appLocale = 'ar';
  /// Write
  void saveLanguageToDisk(String language) async {
    await GetStorage().write('lang', language);
  }

  /// Read
  Future<String> get languageSelected async {
    // ignore: await_only_futures
    String? selectedLanguage = await GetStorage().read('lang');
    // ignore: deprecated_member_use
    appLocale = window.locale.languageCode;
    return selectedLanguage ?? appLocale; // Utilisation de 'ar' comme langue par défaut
  }
}
