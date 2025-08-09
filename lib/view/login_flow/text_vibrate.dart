


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

class AnimatedTextScreen extends StatefulWidget {
  const AnimatedTextScreen({super.key});

  @override
  _AnimatedTextScreenState createState() => _AnimatedTextScreenState();
}

class _AnimatedTextScreenState extends State<AnimatedTextScreen> with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<AnimationController> _vibrationControllers;

  final List<String> textLines = [
    'Track Your Money',
    'Track Your Income',
    'Subscriptions Your Rent',
    'Electricity Bill  Set Goals',
    'Credit Card Bill  Gas Bill',
    'Internet Bill  Water Bill',
    "Know Your Spend EMI's",
    'How Much To Spend',
    'On Time Alerts  Savings'
  ];

  late List<Animation<double>> _staggeredAnimations;
  late List<Animation<double>> _staggeredVibrateAnimations;

  // Animation values for font size and vertical position
  final double _maxFontSize = 30.0;
  final double _minFontSize = 18.0;
  final double _textSpacing = 30.0;
  final double _bottomOffset = 50.0; // Offset from the bottom for the final position

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15), // Increased duration for a smoother, slower animation
    );

    _vibrationControllers = List.generate(textLines.length, (index) {
      return AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      );
    });

    _staggeredAnimations = List.generate(textLines.length, (index) {
      // Each line animates over a shorter interval of the main controller's duration
      final begin = index * 0.05;
      final end = begin + 0.1;

      final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          // CHANGED: Use Curves.bounceOut for the bouncing effect
          curve: Interval(
            begin,
            end,
            curve: Curves.bounceOut,
          ),
        ),
      );

      animation.addStatusListener((status) async {
        if (status == AnimationStatus.completed) {
          _vibrationControllers[index].repeat(reverse: false);

          if (await Vibration.hasVibrator() != null && await Vibration.hasVibrator()!) {
            Vibration.vibrate(duration: 500);
          }
        }
      });
      return animation;
    });

    _staggeredVibrateAnimations = List.generate(textLines.length, (index) {
      return TweenSequence([
        TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 1.02), weight: 50),
        TweenSequenceItem(tween: Tween<double>(begin: 1.02, end: 1.0), weight: 50),
      ]).animate(
        CurvedAnimation(
          parent: _vibrationControllers[index],
          curve: const Interval(0.0, 1.0),
        ),
      );
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    for (var controller in _vibrationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff29E7CD),
      body: Container(
        child: AnimatedBuilder(
          animation: Listenable.merge([_controller, ..._vibrationControllers]),
          builder: (context, child) {
            return Stack(
              children: List.generate(textLines.length, (index) {
                final entranceAnimation = _staggeredAnimations[index];
                final vibrateAnimation = _staggeredVibrateAnimations[index];

                // Calculate the final bottom position of the text based on its index
                // This ensures each line settles above the previous one.
                final targetBottom = _bottomOffset + index * _textSpacing;

                // Animate the bottom position from the top of the screen to its target
                final animatedBottom = Tween<double>(
                  begin: MediaQuery.of(context).size.height,
                  end: targetBottom,
                ).evaluate(entranceAnimation);

                // Animate the font size from max to min
                final animatedFontSize = Tween<double>(
                  begin: _maxFontSize,
                  end: _minFontSize,
                ).evaluate(entranceAnimation);

                // Apply a vibration scale only when the entrance animation is complete
                final scale = entranceAnimation.isCompleted ? vibrateAnimation.value : 1.0;

                return Positioned(
                  left: 0,
                  right: 0,
                  bottom: animatedBottom,
                  child: Transform.scale(
                    scale: scale,
                    child: Opacity(
                      opacity: entranceAnimation.value,
                      child: Text(
                        textLines[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: animatedFontSize,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ),
    );
  }
}
