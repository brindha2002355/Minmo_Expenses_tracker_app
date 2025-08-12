//
// import 'package:flutter/material.dart';
// import 'package:vibration/vibration.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// class AnimatedTextScreen extends StatefulWidget {
//   const AnimatedTextScreen({super.key});
//
//   @override
//   _AnimatedTextScreenState createState() => _AnimatedTextScreenState();
// }
//
// class _AnimatedTextScreenState extends State<AnimatedTextScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _controller;
//   late List<AnimationController> _vibrationControllers;
//   late List<Animation<double>> _staggeredAnimations;
//   late List<Animation<double>> _staggeredVibrateAnimations;
//   bool _hasVibrator = false;
//
//   final List<String> textLines = [
//     'Track Your Money',
//     'Track Your Income',
//     'Subscriptions Your Rent',
//     'Electricity Bill  Set Goals',
//     'Credit Card Bill  Gas Bill',
//     'Internet Bill  Water Bill',
//     "Know Your Spend EMI's",
//     'How Much To Spend',
//     'On Time Alerts  Savings'
//   ];
//
//   final List<double> customFontSizes = [
//     39.57,
//     38.20,
//     28.483,
//     28.502,
//     29.157,
//     32.706,
//     29.157,
//     34.508,
//     29.281,
//   ];
//
//   // layout
//   final double _minBottomOffset = 10.0;
//   final double _lineHeight = 40.0;
//
//   // timing
//   final double _staggerGap = 0.06;
//   final double _animSpan = 0.12;
//   final Duration _controllerDuration = Duration(seconds: 6);
//   final Duration _posAnimDuration = Duration(milliseconds: 300);
//
//   @override
//   void initState() {
//     super.initState();
//
//     Vibration.hasVibrator().then((v) => _hasVibrator = v ?? false);
//
//     _controller = AnimationController(
//       vsync: this,
//       duration: _controllerDuration,
//     );
//
//     _vibrationControllers = List.generate(textLines.length, (i) {
//       return AnimationController(
//         vsync: this,
//         duration: const Duration(milliseconds: 300),
//       );
//     });
//
//     _staggeredAnimations = List.generate(textLines.length, (index) {
//       double begin = (index * _staggerGap);
//       double end = begin + _animSpan;
//       if (begin > 1.0) begin = 1.0;
//       if (end > 1.0) end = 1.0;
//       if (end <= begin) end = (begin + 0.01).clamp(0.0, 1.0);
//
//       final anim = Tween<double>(begin: 0.0, end: 1.0).animate(
//         CurvedAnimation(
//           parent: _controller,
//           curve: Interval(begin, end, curve: Curves.easeOutBack),
//         ),
//       );
//
//       anim.addStatusListener((status) {
//         if (status == AnimationStatus.completed) {
//           _vibrationControllers[index].repeat(reverse: true);
//           if (_hasVibrator) Vibration.vibrate(duration: 180);
//         }
//       });
//
//       return anim;
//     });
//
//     _staggeredVibrateAnimations =
//         List.generate(textLines.length, (index) {
//           return TweenSequence([
//             TweenSequenceItem(
//                 tween: Tween<double>(begin: 1.0, end: 1.02), weight: 50),
//             TweenSequenceItem(
//                 tween: Tween<double>(begin: 1.02, end: 1.0), weight: 50),
//           ]).animate(_vibrationControllers[index]);
//         });
//
//     _controller.forward();
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     for (var c in _vibrationControllers) {
//       c.dispose();
//     }
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       backgroundColor: const Color(0xff29E7CD),
//       body: AnimatedBuilder(
//         animation: Listenable.merge([_controller, ..._vibrationControllers]),
//         builder: (context, child) {
//           return Stack(
//             children: List.generate(textLines.length, (index) {
//               final entrance = _staggeredAnimations[index];
//               final vibrate = _staggeredVibrateAnimations[index];
//               final bool started = entrance.value > 0.01;
//
//               // count how many lines ABOVE current one have started
//               int linesAbove = 0;
//               for (int j = 0; j < index; j++) {
//                 if (_staggeredAnimations[j].value > 0.01) linesAbove++;
//               }
//
//               // bottom-most line has index 0
//               final double targetBottom =
//                   _minBottomOffset + linesAbove * _lineHeight;
//
//               final double bottom = started ? targetBottom : screenHeight;
//
//               final double scale =
//               (entrance.status == AnimationStatus.completed)
//                   ? vibrate.value
//                   : 1.0;
//
//               final double opacity = entrance.value.clamp(0.0, 1.0);
//
//               return AnimatedPositioned(
//                 duration: _posAnimDuration,
//                 curve: Curves.easeOut,
//                 left: 0,
//                 right: 0,
//                 bottom: bottom,
//                 child: Transform.scale(
//                   scale: scale,
//                   child: Opacity(
//                     opacity: opacity,
//                     child: Text(
//                       textLines[index],
//                       textAlign: TextAlign.center,
//                       style: GoogleFonts.inter(
//                         fontSize: customFontSizes[index],
//                         color: Colors.white,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             }),
//           );
//         },
//       ),
//     );
//   }
// }
//
//
//
import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import 'package:google_fonts/google_fonts.dart';

class AnimatedTextScreen extends StatefulWidget {
  const AnimatedTextScreen({super.key});

  @override
  _AnimatedTextScreenState createState() => _AnimatedTextScreenState();
}

class _AnimatedTextScreenState extends State<AnimatedTextScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late List<AnimationController> _vibrationControllers;
  late List<Animation<double>> _staggeredAnimations;
  late List<Animation<double>> _staggeredVibrateAnimations;
  bool _hasVibrator = false;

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

  final List<double> customFontSizes = [
    39.57,
    38.20,
    28.483,
    28.502,
    29.157,
    32.706,
    29.157,
    34.508,
    29.281,
  ];


  final double _minBottomOffset = 10.0;
  final double _lineHeight = 45.0;
  final double firstLineExtraOffset = 20.0;

  // timing
  final double _staggerGap = 0.06;
  final double _animSpan = 0.12;
  final Duration _controllerDuration = Duration(seconds: 6);
  final Duration _posAnimDuration = Duration(milliseconds: 300);

  @override
  void initState() {
    super.initState();

    Vibration.hasVibrator().then((v) => _hasVibrator = v ?? false);

    _controller = AnimationController(
      vsync: this,
      duration: _controllerDuration,
    );

    _vibrationControllers = List.generate(textLines.length, (i) {
      return AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      );
    });

    _staggeredAnimations = List.generate(textLines.length, (index) {
      double begin = (index * _staggerGap);
      double end = begin + _animSpan;
      if (begin > 1.0) begin = 1.0;
      if (end > 1.0) end = 1.0;
      if (end <= begin) end = (begin + 0.01).clamp(0.0, 1.0);

      final anim = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(begin, end, curve: Curves.easeOutBack),
        ),
      );

      anim.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _vibrationControllers[index].repeat(reverse: true);
          if (_hasVibrator) Vibration.vibrate(duration: 180);
        }
      });

      return anim;
    });

    _staggeredVibrateAnimations = List.generate(textLines.length, (index) {
      return TweenSequence([
        TweenSequenceItem(
            tween: Tween<double>(begin: 1.0, end: 1.02), weight: 50),
        TweenSequenceItem(
            tween: Tween<double>(begin: 1.02, end: 1.0), weight: 50),
      ]).animate(_vibrationControllers[index]);
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    for (var c in _vibrationControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xff29E7CD),
      body: AnimatedBuilder(
        animation: Listenable.merge([_controller, ..._vibrationControllers]),
        builder: (context, child) {
          return Stack(
            children: List.generate(textLines.length, (index) {
              final entrance = _staggeredAnimations[index];
              final vibrate = _staggeredVibrateAnimations[index];
              final bool started = entrance.value > 0.01;


              int linesAbove = 0;
              for (int j = 0; j < index; j++) {
                if (_staggeredAnimations[j].value > 0.01) linesAbove++;
              }

              final double targetBottom = _minBottomOffset + linesAbove * _lineHeight;


              final double initialAppearOffset = 60.0; // tweak height
              final double bottom = started
                  ? targetBottom
                  : (index == 0
                  ? _minBottomOffset + initialAppearOffset // 20px above original bottom
                  : screenHeight);

              final double scale =
              (entrance.status == AnimationStatus.completed)
                  ? vibrate.value
                  : 1.0;

              final double opacity = entrance.value.clamp(0.0, 1.0);

              return AnimatedPositioned(
                duration: _posAnimDuration,
                curve: Curves.easeOut,
                left: 0,
                right: 0,
                bottom: bottom,
                child: Transform.scale(
                  scale: scale,
                  child: Opacity(
                    opacity: opacity,
                    child: Text(
                      textLines[index],
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: customFontSizes[index],
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
