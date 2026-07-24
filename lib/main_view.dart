import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gamma_setter/components/content_view.dart';
import 'package:gamma_setter/controllers/controller.dart';
import 'package:get/get.dart';
import 'package:hotkey_manager/hotkey_manager.dart';
import 'package:window_manager/window_manager.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> with WindowListener {

  final controller= Get.find<Controller>();

  Future<void> initHotKey() async {
    HotKey reduceGamma = HotKey(
      key: PhysicalKeyboardKey.arrowLeft,
      modifiers: [HotKeyModifier.control],
      scope: HotKeyScope.inapp,
    );
    await hotKeyManager.register(
      reduceGamma,
      keyDownHandler: (hotKey) async {
        if(controller.gamma.value<=-0.5){
          return;
        }
        double fixedValue = double.parse((controller.gamma.value-0.05).toStringAsFixed(2));
        controller.gamma.value=fixedValue;
        controller.updateGamma();
      },
    );

    HotKey increaseGamma = HotKey(
      key: PhysicalKeyboardKey.arrowRight,
      modifiers: [HotKeyModifier.control],
      scope: HotKeyScope.inapp,
    );
    await hotKeyManager.register(
      increaseGamma,
      keyDownHandler: (hotKey) async {
        if(controller.gamma.value>=0.5){
          return;
        }
        double fixedValue = double.parse((controller.gamma.value+0.05).toStringAsFixed(2));
        controller.gamma.value=fixedValue;
        controller.updateGamma();
      },
    );

    HotKey reduceGammaBg= HotKey(
      key: PhysicalKeyboardKey.arrowLeft,
      modifiers: [HotKeyModifier.control, HotKeyModifier.alt],
      scope: HotKeyScope.system,
    );

    await hotKeyManager.register(
      reduceGammaBg,
      keyDownHandler: (hotKey) async {
        if(controller.gamma.value<=-0.5){
          return;
        }
        double fixedValue = double.parse((controller.gamma.value-0.05).toStringAsFixed(2));
        controller.gamma.value=fixedValue;
        controller.updateGamma();
      },
    );

    HotKey increaseGammaBg= HotKey(
      key: PhysicalKeyboardKey.arrowRight,
      modifiers: [HotKeyModifier.control, HotKeyModifier.alt],
      scope: HotKeyScope.system,
    );

    await hotKeyManager.register(
      increaseGammaBg,
      keyDownHandler: (hotKey) async {
        if(controller.gamma.value>=0.5){
          return;
        }
        double fixedValue = double.parse((controller.gamma.value+0.05).toStringAsFixed(2));
        controller.gamma.value=fixedValue;
        controller.updateGamma();
      },
    );
  }

  @override
  void initState() {
    super.initState();
    windowManager.addListener(this);
    initHotKey();
  }

 @override
  void dispose() {
    windowManager.removeListener(this);
    super.dispose();
  }

  @override
  Future<void> onWindowClose() async {
    bool isPreventClose = await windowManager.isPreventClose();
    if(isPreventClose){
      controller.gamma.value = 0.0;
      controller.updateGamma(onClose: true);
      await windowManager.setPreventClose(false);
      await windowManager.close();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 30,
          child: Row(
            children: [
              Expanded(child: DragToMoveArea(child: Container())),
              Row(
                children: [
                  WindowCaptionButton.minimize(
                    brightness: Theme.of(context).brightness,
                    onPressed: ()=>windowManager.minimize()
                  ),
                  WindowCaptionButton.close(
                    brightness: Theme.of(context).brightness,
                    onPressed: ()=>windowManager.close()
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(child: ContentView())
      ],
    );
  }
}