import 'package:flutter/material.dart';
import '../../../widgets/animated_slide_fade.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.teal.shade50,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSlideFade(
              child: Image.asset('assets/images/page3_img.png', height: 250),
            ),
            const SizedBox(height: 20),
            AnimatedSlideFade(
              delay: const Duration(milliseconds: 500),
              child: const Text(
                'Start Your Style Journey',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 30),
            AnimatedSlideFade(
              delay: const Duration(milliseconds: 800),
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to home or login
                },
                child: const Text('Get Started'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
