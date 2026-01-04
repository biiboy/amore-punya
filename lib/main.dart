import 'package:amore_hris_android/routes/route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent));
    return GetMaterialApp(
        // Remove the debug banner
        locale: Locale('id'), // Set locale ke bahasa Indonesia
        supportedLocales: [
          Locale('en'), // Bahasa Inggris
          Locale('id'), // Bahasa Indonesia
        ],
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        debugShowCheckedModeBanner: false,
        title: "AMORE HRIS",
        theme: ThemeData(

            // enable Material 3
            fontFamily: 'web',
            useMaterial3: true,
            primarySwatch: Colors.red),
        initialRoute: '/splash',
        getPages: route());
  }
}
