import 'dart:ffi';
import 'package:get/get.dart';

// pub extern "C" fn set_gamma(gamma: f64)
typedef SetGammaNative = Void Function(Double gamma);
typedef SetGamma = void Function(double gamma);

class Controller extends GetxController {
  RxDouble gamma=0.0.obs;

  late DynamicLibrary dynamicLib;
  late SetGamma setGamma;

  Future<void> init() async {
    dynamicLib = DynamicLibrary.open("core.dll");
    setGamma = dynamicLib.lookupFunction<SetGammaNative, SetGamma>("set_gamma");
  }

  void updateGamma(){
    setGamma(gamma.value);
  }
}