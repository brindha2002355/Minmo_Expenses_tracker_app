import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../spends_amount_view/bank_accounts.dart';

// class SortingMessagesPage extends StatefulWidget {
//   const SortingMessagesPage({super.key});
//
//   @override
//   State<SortingMessagesPage> createState() => _SortingMessagesPageState();
// }
//
// class _SortingMessagesPageState extends State<SortingMessagesPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(seconds: 2),
//     )..repeat(); // shimmer keep looping
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           final height = constraints.maxHeight;
//           final width = constraints.maxWidth;
//
//           // responsive sizes
//           final iconHeight = height * 0.12;
//           final iconWidth = width * 0.25;
//           final titleFont = width * 0.07;   // scales with screen width
//           final subFont = width * 0.04;     // subtitle scaling
//           final privacyFont = width * 0.038;
//
//           return Center(
//             child: ConstrainedBox(
//               constraints: BoxConstraints(
//                 maxWidth: 600, // keep text narrow even on big tablets
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Icon
//                   Container(
//                     height: iconHeight,
//                     width: iconWidth,
//                     decoration: BoxDecoration(
//                       gradient: const LinearGradient(
//                         colors: [Color(0xFF4EE1C7), Color(0xFF009688)],
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                       ),
//                       borderRadius: BorderRadius.circular(width * 0.08),
//                     ),
//                     child: Padding(
//                       padding: EdgeInsets.all(width * 0.03),
//                       child: Image.asset("assets/images/messages.png"),
//                     ),
//                   ),
//
//                   SizedBox(height: height * 0.04),
//
//                   // Animated shimmer text
//                   AnimatedBuilder(
//                     animation: _controller,
//                     builder: (context, child) {
//                       return Stack(
//                         children: [
//                           Text(
//                             "Sorting Messages",
//                             style: GoogleFonts.inter(
//                               fontSize: titleFont,
//                               fontWeight: FontWeight.bold,
//                               color: const Color(0xff25D0B8),
//                             ),
//                           ),
//                           ShaderMask(
//                             shaderCallback: (bounds) {
//                               final progress = _controller.value;
//                               final xPos = bounds.width * progress;
//                               return LinearGradient(
//                                 begin: Alignment.centerLeft,
//                                 end: Alignment.centerRight,
//                                 colors: [
//                                   Colors.white.withOpacity(0.0),
//                                   Colors.white,
//                                   Colors.white.withOpacity(0.0),
//                                 ],
//                                 stops: [
//                                   (xPos - 0.2 * bounds.width) / bounds.width,
//                                   xPos / bounds.width,
//                                   (xPos + 0.2 * bounds.width) / bounds.width,
//                                 ],
//                               ).createShader(bounds);
//                             },
//                             blendMode: BlendMode.srcATop,
//                             child: Text(
//                               "Sorting Messages",
//                               style: GoogleFonts.inter(
//                                 fontSize: titleFont,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.teal,
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//
//                   SizedBox(height: height * 0.02),
//
//                   // Subtitle
//                   Text(
//                     "To keep your finances on track, we just need\naccess to your SMS for bank alerts.",
//                     style: GoogleFonts.inter(
//                       color: const Color(0xff969696),
//                       fontSize: subFont,
//                     ),
//                     textAlign: TextAlign.center,
//                   ),
//
//                   SizedBox(height: height * 0.25),
//
//                   // Privacy note
//                   Text(
//                     "“Your data stays safe in your phone”",
//                     style: GoogleFonts.inter(
//                       color: Colors.white,
//                       fontSize: privacyFont,
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


class SortingMessagesPage extends StatefulWidget {
  const SortingMessagesPage({super.key});

  @override
  State<SortingMessagesPage> createState() => _SortingMessagesPageState();
}

class _SortingMessagesPageState extends State<SortingMessagesPage>
    with TickerProviderStateMixin {
  late AnimationController shimmerController;
  late AnimationController circleController;
  bool showCircle = false;

  @override
  void initState() {
    super.initState();

    shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    circleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    // wait 3s then expand circle
    Timer(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() => showCircle = true);
        circleController.forward().whenComplete(() {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 800),
              pageBuilder: (_, __, ___) => const BankAccountsPage(),
            ),
          );
        });
      }
    });
  }

  @override
  void dispose() {
    shimmerController.dispose();
    circleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Main Column content
            LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final height = constraints.maxHeight;
                final width = constraints.maxWidth;

                // responsive sizes
                final iconHeight = height * 0.12;
                final iconWidth = width * 0.25;
                final titleFont = width * 0.07;   // scales with screen width
                final subFont = width * 0.04;     // subtitle scaling
                final privacyFont = width * 0.038;
                return ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 600, // keep text narrow even on big tablets
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Hero(
                        tag: "msgBox",



                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Image.asset("assets/animation/messaging.gif",height:66,width: 68,),
                          ),

                      ),
                      const SizedBox(height: 30),

                      // Shimmer Text
                      AnimatedBuilder(
                        animation: shimmerController,
                        builder: (context, child) {
                          final progress = shimmerController.value;
                          return Stack(
                            children: [
                              Text(
                                "Sorting Messages",
                                style: GoogleFonts.inter(
                                  fontSize: titleFont,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xff25D0B8),
                                ),
                              ),
                              ShaderMask(
                                shaderCallback: (bounds) {
                                  final xPos = bounds.width * progress;
                                  return LinearGradient(
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                    colors: [
                                      Colors.white.withOpacity(0.0),
                                      Colors.white,
                                      Colors.white.withOpacity(0.0),
                                    ],
                                    stops: [
                                      (xPos - 0.2 * bounds.width) / bounds.width,
                                      xPos / bounds.width,
                                      (xPos + 0.2 * bounds.width) / bounds.width,
                                    ],
                                  ).createShader(bounds);
                                },
                                blendMode: BlendMode.srcATop,
                                child: Text(
                                  "Sorting Messages",
                                  style: GoogleFonts.inter(
                                    fontSize: titleFont,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff25D0B8),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: height * 0.02),

                      // Subtitle
                      Text(
                        "To keep your finances on track, we just need\naccess to your SMS for bank alerts.",
                        style: GoogleFonts.inter(
                          color: const Color(0xff969696),
                          fontSize: subFont,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: height * 0.25),

                      // Privacy note
                      Text(
                        "“Your data stays safe in your phone”",
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: privacyFont,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                );
              },

            ),

            // Expanding Circle Animation
            if (showCircle)
              AnimatedBuilder(
                animation: circleController,
                builder: (context, child) {
                  final scale = Tween<double>(begin: 0.0, end: 6.0)
                      .animate(CurvedAnimation(
                    parent: circleController,
                    curve: Curves.easeOut,
                  ))
                      .value;
                  return Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.white.withOpacity(0.6),
                            blurRadius: 40,
                            spreadRadius: 20,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
//
// class BankAccountsPage extends StatelessWidget {
//   const BankAccountsPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           const SizedBox(height: 80), // top padding
//           Center(
//             child: Hero(
//               tag: "msgBox",
//               child: Container(
//                 height: 90,
//                 width: width * 0.25,
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF4EE1C7), Color(0xFF009688)],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                   ),
//                   borderRadius: BorderRadius.circular(width * 0.07),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.25),
//                       blurRadius: 12,
//                       offset: const Offset(0, 5),
//                     )
//                   ],
//                 ),
//                 child: Padding(
//                   padding: EdgeInsets.all(width * 0.03),
//                   child: Image.asset("assets/images/messages.png"),
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 40),
//           const Text(
//             "Bank Accounts Page",
//             style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
