import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:gaith/firebase_options.dart';
import 'package:get/get.dart';
import 'app/bindings/initial_binding.dart';
import 'routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'تطبيق السيرة الذاتية',
      initialBinding: InitialBinding(),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      locale: Locale('ar', 'SA'),
      fallbackLocale: Locale('ar', 'SA'),
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo',
      ),
    );
  }
}