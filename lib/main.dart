import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:minmo/view/login_flow/login_flow.dart';
import 'package:minmo/view/onboarding/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => OnboardingScreen()),
        GetPage(name: '/login', page: () => LetsGetStartedScreen()),
        // GetPage(name: '/continue_with_phone', page: () => ContinueWithPhoneScreen()),
        // GetPage(name: '/login', page: () => ()),
      ],
    );
  }
}

