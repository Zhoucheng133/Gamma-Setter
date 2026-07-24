import 'package:flutter/material.dart';
import 'package:gamma_setter/components/dialogs.dart';
import 'package:gamma_setter/controllers/controller.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContentView extends StatefulWidget {
  const ContentView({super.key});

  @override
  State<ContentView> createState() => _ContentViewState();
}

class _ContentViewState extends State<ContentView> {

  final controller = Get.find<Controller>();

  late SharedPreferences prefs;

  Future<void> toggleStepped() async {
    controller.toggleStepped();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.handleTips(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(()=>
      Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SliderTheme(
                  data: SliderThemeData(
                    overlayColor: Colors.transparent,
                    overlayShape: const RoundSliderOverlayShape(overlayRadius: 0.0),
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 10,
                      elevation: 0,
                      pressedElevation: 0,
                    ),
                  ),
                  child: Slider(
                    value: controller.gamma.value, 
                    max: 0.5,
                    min: -0.5,
                    divisions: controller.stepped.value ? 20 : null,
                    onChanged: (value){
                      double fixedValue = double.parse(value.toStringAsFixed(2));
                      controller.gamma.value = fixedValue;
                      controller.updateGamma();
                    },
                  ),
                ),
              ),
              const SizedBox(height: 10,),
              Text(
                controller.gamma.value.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: 20,
                )
              )
            ],
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Column(
              spacing: 5,
              crossAxisAlignment: .start,
              children: [
                Row(
                  mainAxisSize: .min,
                  children: [
                    Checkbox(
                      splashRadius: 0,
                      value: controller.stepped.value, 
                      visualDensity: VisualDensity.compact,
                      onChanged: (val)=>toggleStepped()
                    ),
                    GestureDetector(
                      onTap: ()=>toggleStepped(),
                      child: Text("Show step marks")
                    )
                  ],
                ),
                Row(
                  mainAxisSize: .min,
                  children: [
                    Checkbox(
                      splashRadius: 0,
                      value: controller.osd.value, 
                      visualDensity: VisualDensity.compact,
                      onChanged: (val)=>controller.toggleOsd(),
                    ),
                    GestureDetector(
                      onTap: ()=>controller.toggleOsd(),
                      child: Text("Show OSD when gamma is changed")
                    )
                  ],
                ),
                Row(
                  mainAxisSize: .max,
                  mainAxisAlignment: .end,
                  children: [
                    FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            bottomLeft: Radius.circular(20)
                          )
                        )
                      ),
                      onPressed: (){
                        controller.gamma.value = 0.0;
                        controller.updateGamma();
                      }, 
                      child: Icon(Icons.refresh_rounded)
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder()
                      ),
                      onPressed: ()=>controller.showTips(context), 
                      child: Icon(
                        Icons.help_rounded,
                      )
                    ),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(20),
                            bottomRight: Radius.circular(20)
                          )
                        )
                      ),
                      onPressed: ()=>showAbout(context), 
                      child: Icon(Icons.info_rounded)
                    ),
                  ],
                ),
              ],
            )
          )
        ],
      ),
    );
  }
}