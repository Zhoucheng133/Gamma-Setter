import 'dart:ui';

import 'package:get/get.dart';

class LanguageType{
  String name;
  Locale locale;

  LanguageType(this.name, this.locale);
}

List<LanguageType> get supportedLocales => [
  LanguageType("English", Locale("en", "US")),
  LanguageType("简体中文", Locale("zh", "CN")),
];

class Controller extends GetxController {
  RxDouble gamma=0.0.obs;

  Future<void> init() async {

  }

  void updateGamma(){
    print(gamma.value);
  }
}