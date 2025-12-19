import 'package:flutter/material.dart';
import 'package:gamma_setter/controllers/controller.dart';
import 'package:gamma_setter/main_view.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hotkey_manager/hotkey_manager.dart';
import 'package:window_manager/window_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();
  await hotKeyManager.unregisterAll();
  WindowOptions windowOptions = WindowOptions(
    size: Size(500, 450),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hidden,
    title: 'Gamma Setter',
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.setResizable(false);
    await windowManager.setPreventClose(true);
    await windowManager.show();
    await windowManager.focus();
  });
  final controller=Get.put(Controller()); 
  await controller.init();
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final controller=Get.find<Controller>();

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness; 
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: brightness==Brightness.dark ? ThemeData.dark().copyWith(
        textTheme: GoogleFonts.notoSansScTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white, 
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.grey,
          brightness: Brightness.dark,
        ),
      ) : ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        textTheme: GoogleFonts.notoSansScTextTheme(),
      ),
      home: Scaffold(
        body: MainView()
      ),
    );
  }
}
