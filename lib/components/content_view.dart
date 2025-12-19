import 'package:flutter/material.dart';
import 'package:gamma_setter/controllers/controller.dart';
import 'package:get/get.dart';

class ContentView extends StatefulWidget {
  const ContentView({super.key});

  @override
  State<ContentView> createState() => _ContentViewState();
}

class _ContentViewState extends State<ContentView> {

  final controller = Get.find<Controller>();

  @override
  Widget build(BuildContext context) {
    return Obx(()=>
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
                max: 5,
                min: -5,
                divisions: 20,
                onChanged: (value){
                  controller.gamma.value = value;
                },
                onChangeEnd: (value){
                  // 修改gamma
                },
              ),
            ),
          ),
          const SizedBox(height: 10,),
          Text(controller.gamma.value.toStringAsFixed(2))
        ],
      ),
    );
  }
}