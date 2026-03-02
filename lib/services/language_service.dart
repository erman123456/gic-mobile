import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gic_mobile/constants/pref_key.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:jiffy/jiffy.dart';

class LanguageService extends GetxService {
  static LanguageService get to => Get.find();

  static const defaultLang = 'id';

  final box = Hive.box('gic');
  final currLang = defaultLang.obs;

  @override
  void onInit() {
    super.onInit();

    final savedLang = box.get(PrefKey.currentLanguage);

    if (savedLang == null) {
      box.put(PrefKey.currentLanguage, currLang.value);
    } else {
      currLang.value = savedLang;
    }
  }

  void changeLocale(String languageId) {
    final locale = Locale(languageId, '');

    currLang.value = languageId;
    box.put(PrefKey.currentLanguage, languageId);

    Get.updateLocale(locale);
    Jiffy.locale(languageId);
  }

  void setToDefault() {
    changeLocale(defaultLang);
  }
}
