import 'package:flutter/material.dart';
import '../../../widgets/animated_slide_fade.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.pink.shade50,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSlideFade(
              child: Image.asset('assets/images/page2_img.png', height: 250),
            ),
            const SizedBox(height: 20),
            AnimatedSlideFade(
              delay: const Duration(milliseconds: 500),
              child: const Text(
                'Tailored Just for You',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
