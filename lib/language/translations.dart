import 'package:get/get.dart';
import 'package:melion/language/utils/langs/ar.dart';
import 'package:melion/language/utils/langs/fr.dart';
import 'package:melion/language/utils/langs/en.dart';
import 'package:melion/language/utils/langs/id.dart';
import 'package:melion/language/utils/langs/ur.dart';

class Translation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'fr': fr,
        'ar': ar,
        'en':en,
        'ur':ur,
        'id':id,
      };
}
