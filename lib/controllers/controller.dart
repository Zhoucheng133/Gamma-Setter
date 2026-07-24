import 'dart:ffi';
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// pub extern "C" fn set_gamma(gamma: f64)
typedef SetGammaNative = Void Function(Double gamma);
typedef SetGamma = void Function(double gamma);

// func InitOsd()
typedef InitOsdNative = Void Function();
typedef InitOsd = void Function();

// func ShowOsd(text *C.char)
typedef ShowOsdNative = Void Function(Pointer<Utf8> text);
typedef ShowOsd = void Function(Pointer<Utf8> text);

class Controller extends GetxController {
  RxDouble gamma=0.0.obs;

  late DynamicLibrary dynamicLib;
  late SetGamma setGamma;

  late DynamicLibrary osdLib;
  // late InitOsd initOsd;
  late ShowOsd showOsd;

  late SharedPreferences prefs;

  RxBool stepped=RxBool(true);
  RxBool osd=RxBool(true);

  static initOsdHandler(List params){
    final DynamicLibrary osdLib = DynamicLibrary.open("osd.dll");
    final initOsd = osdLib.lookupFunction<InitOsdNative, InitOsd>("InitOsd");
    initOsd();
  }

  Future<void> init() async {
    dynamicLib = DynamicLibrary.open("core.dll");
    setGamma = dynamicLib.lookupFunction<SetGammaNative, SetGamma>("set_gamma");

    osdLib = DynamicLibrary.open("osd.dll");
    showOsd = osdLib.lookupFunction<ShowOsdNative, ShowOsd>("ShowOsd");
    compute(initOsdHandler, []);

    prefs = await SharedPreferences.getInstance();
    stepped.value = prefs.getBool('stepped') ?? true;
    osd.value = prefs.getBool('osd') ?? true;
  }

  toggleStepped() async {
    prefs.setBool('stepped', !stepped.value);
    stepped.value = !stepped.value;
  }

  toggleOsd(){
    prefs.setBool('osd', !osd.value);
    osd.value = !osd.value;
  }

  void showTips(BuildContext context){
    showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          title: Text("Tips"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Drag the slider to adjust the display gamma.\nYou can also use Ctrl + Alt + ← / →."),
              const SizedBox(height: 5,),
              Text("Use Ctrl + Alt + ↓ to reset the gamma value."),
              const SizedBox(height: 5,),
              Text("Lower gamma: low contrast, seems lighter.\nHigher gamma: high contrast, seems darker."),
              const SizedBox(height: 5,),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Show this tip again by clicking the "),
                  Icon(Icons.help_rounded),
                  Text(" button."),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: ()=>Navigator.of(context).pop(), 
              child: Text("OK")
            )
          ]
        );
      }
    );
  }

  void handleTips(BuildContext context){
    if(prefs.getBool("tips")==null){
      prefs.setBool("tips", true);
      showTips(context);
    }
  }

  void updateGamma({bool onClose=false}){
    setGamma(gamma.value);
    if(!onClose && osd.value){
      showOsd(gamma.value.toStringAsFixed(2).toNativeUtf8());
    }
  }
}