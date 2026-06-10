import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

// pub extern "C" fn set_gamma(gamma: f64)
typedef SetGammaNative = Void Function(Double gamma);
typedef SetGamma = void Function(double gamma);

class Controller extends GetxController {
  RxDouble gamma=0.0.obs;

  late DynamicLibrary dynamicLib;
  late SetGamma setGamma;
  late SharedPreferences prefs;

  RxBool stepped=RxBool(true);

  Future<void> init() async {
    dynamicLib = DynamicLibrary.open("core.dll");
    setGamma = dynamicLib.lookupFunction<SetGammaNative, SetGamma>("set_gamma");
    prefs = await SharedPreferences.getInstance();
    stepped.value = prefs.getBool('stepped') ?? true;
  }

  toggleStepped() async {
    prefs.setBool('stepped', !stepped.value);
    stepped.value = !stepped.value;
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
              Text("Drag the slider to adjust the display gamma.\nYou can also use Ctrl + ← / →."),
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

  void updateGamma(){
    setGamma(gamma.value);
  }
}