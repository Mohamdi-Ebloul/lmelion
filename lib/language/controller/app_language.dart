import 'package:get/get.dart';
import 'package:melion/language/utils/local_storage/local_storgae.dart';

import 'dart:ui';

class AppLanguage extends GetxController {
  var appLocale = 'ar';

  @override
  void onInit() async {
    super.onInit();
    LocalStorage localStorage = LocalStorage();

    String? storedLanguage = await localStorage.languageSelected;
    // ignore: unnecessary_null_comparison
    if (storedLanguage != null) {
      appLocale = storedLanguage;
    } else {
      // ignore: deprecated_member_use
      appLocale = window.locale.languageCode;
      localStorage.saveLanguageToDisk(appLocale);
    }

    update();
    Get.updateLocale(Locale(appLocale));
  }

  void changeLanguage(String type) async {
    LocalStorage localStorage = LocalStorage();

    if (appLocale == type) {
      return;
    }
    if (type == 'ar') {
      appLocale = 'ar';
      localStorage.saveLanguageToDisk('ar');
    } else if (type=='fr'){
      appLocale = 'fr';
      localStorage.saveLanguageToDisk('fr');
    }else if(type=='en'){
       appLocale = 'en';
      localStorage.saveLanguageToDisk('en');
    }else if(type=='id'){
       appLocale = 'id';
      localStorage.saveLanguageToDisk('id');
    }else{
        appLocale = 'urdu';
      localStorage.saveLanguageToDisk('urdu');
    }
    update();
  }
}
