// lib/views/onboarding/onboarding_screen.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/onboarding_controllers.dart';
import 'onboarding_page1.dart';
import 'onboarding_page2.dart';
import 'onboarding_page3.dart' hide OnboardingPage1;

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      body: PageView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          if (index == 0) return OnboardingPage();
          if (index == 1) return OnboardingPage2();
          return OnboardingPage3();
        },
      )

    );
  }
}
