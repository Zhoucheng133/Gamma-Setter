import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:gamma_setter/controllers/controller.dart';
import 'package:gamma_setter/lang/en_us.dart';
import 'package:gamma_setter/lang/zh_cn.dart';
import 'package:gamma_setter/main_view.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:window_manager/window_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();
  WindowOptions windowOptions = WindowOptions(
    size: Size(500, 400),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hidden,
    title: 'Gamma Setter',
  );
  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.setResizable(false);
    await windowManager.show();
    await windowManager.focus();
  });
  final controller=Get.put(Controller()); 
  await controller.init();
  runApp(const MainApp());
}

class MainTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': enUS,
    'zh_CN': zhCN,
  };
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
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate
      ],
      debugShowCheckedModeBanner: false,
      translations: MainTranslations(),
      locale: controller.lang.value.locale, 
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
      supportedLocales: supportedLocales.map((item)=>item.locale).toList(), 
      fallbackLocale: Locale('en', 'US'), 
      home: Scaffold(
        body: MainView()
      ),
    );
  }
}
