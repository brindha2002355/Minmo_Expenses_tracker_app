//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../controllers/onboarding_controllers.dart';
// import 'package:google_fonts/google_fonts.dart';
//
//
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
//
// class OnboardingPage1 extends StatelessWidget {
//   final OnboardingController controller = Get.put(OnboardingController());
//
//   OnboardingPage1({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final screenSize = MediaQuery.of(context).size;
//
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Obx(() {
//                 final isShrunk = controller.isShrunk.value;
//                 return AnimatedContainer(
//                   duration: const Duration(milliseconds: 1200),
//                   curve: Curves.easeInOut,
//                   width: isShrunk ? 120 : screenSize.width,
//                   height: isShrunk ? 120 : screenSize.height,
//                   decoration: BoxDecoration(
//                     gradient: const LinearGradient(
//                       colors: [Color(0xFF12C6AD), Color(0xFF29E5CC)],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(isShrunk ? 32 : 0),
//                   ),
//                   child: Center(
//                     child: Image.asset("assets/Frame.png", height: 60),
//                   ),
//                 );
//               }),
//               const SizedBox(height: 32),
//               Obx(() {
//                 final messageData = controller.messages[controller.currentTextIndex.value];
//                 final text = messageData["text"] as String;
//                 final color = messageData["color"] as Color;
//                 final highlight = messageData["highlight"] as Color;
//
//                 final parts = text.split(" ");
//                 final lastWord = parts.removeLast();
//
//                 return Text.rich(
//                   TextSpan(
//                     children: [
//                       TextSpan(
//                         text: parts.join(" ") + " ",
//                         style: GoogleFonts.inter(
//                           fontSize: 20,
//                           color: color,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       TextSpan(
//                         text: lastWord,
//                         style: GoogleFonts.inter(
//                           fontSize: 20,
//                           color: highlight == Colors.transparent ? color : highlight,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                   textAlign: TextAlign.center,
//                 );
//               })
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../controllers/onboarding_controllers.dart';
 import 'package:flutter/material.dart';

import '../../widgets/animated_slide_fade.dart';

class OnboardingPage extends StatefulWidget {
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
 final OnboardingController controller = Get.put(OnboardingController());

 @override
 Widget build(BuildContext context) {
  final screenSize = MediaQuery.of(context).size;

  return Scaffold(
   backgroundColor: Colors.black,
   body: Center(
     child: Obx(() {
        final page = controller.page.value;

      return SingleChildScrollView(
        child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         children: [
          // Or any consistent height you want
          // Obx(() => AnimatedContainer(
          //   duration: const Duration(milliseconds: 1200),
          //   curve: Curves.easeInOut,
          //   width: controller.isShrunk.value ? 100 : screenSize.width,
          //   height: controller.isShrunk.value ? 100 : screenSize.height ,
          //   decoration: BoxDecoration(
          //    gradient: const LinearGradient(
          //     colors: [Color(0xFF12C6AD), Color(0xFF29E5CC)],
          //     begin: Alignment.topLeft,
          //     end: Alignment.bottomRight,
          //    ),
          //    borderRadius: BorderRadius.circular(controller.isShrunk.value ? 32 : 0),
          //   ),
          //   child: Column(
          //    mainAxisAlignment: MainAxisAlignment.center,
          //    children: [
          //     Image.asset(
          //      "assets/Frame.png",
          //      height: controller.isShrunk.value ? 39 : 100,
          //      width: controller.isShrunk.value ? 62 : 150,
          //     ),
          //     if (!controller.isShrunk.value) ...[
          //      const SizedBox(height: 16),
          //      Text(
          //       "minmo",
          //       style: GoogleFonts.inter(
          //        fontSize: 32,
          //        fontWeight: FontWeight.w600,
          //        color: Colors.white,
          //       ),
          //      ),
          //     ]
          //    ],
          //   ),
          //  )),
         SizedBox(
         height: screenSize.height,
         width: screenSize.width,
         child: Stack(
          alignment: Alignment.center,
          children: [
           // Gradient container with logo
           Obx(() {
            final shrunk = controller.isShrunk.value;
            final movedUp = controller.isMovedUp.value;

            // Top position logic
            final centerTop = (screenSize.height / 2) - (shrunk ? 50 : screenSize.height / 2);
            final movedTop = centerTop - 20; // 5px above

            return AnimatedPositioned(
             duration: const Duration(milliseconds: 800), // quicker move up
             curve: Curves.easeInOut,
             top: movedUp ? movedTop : centerTop,
             left: shrunk ? (screenSize.width / 2 - 50) : 0,
             width: shrunk ? 100 : screenSize.width,
             height: shrunk ? 100 : screenSize.height,
             child: AnimatedContainer(
              duration: const Duration(milliseconds: 2000), // shrink over 2s
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
               gradient: const LinearGradient(
                colors: [Color(0xFF12C6AD), Color(0xFF29E5CC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
               ),
               borderRadius: BorderRadius.circular(shrunk ? 32 : 0),
              ),
              child: Center(
               child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 Image.asset(
                  "assets/Frame.png",
                  height: shrunk ? 39 : 100,
                  width: shrunk ? 62 : 150,
                  fit: BoxFit.contain,
                 ),
                 if (!shrunk) ...[
                  const SizedBox(height: 16),
                  Text(
                   "minmo",
                   style: GoogleFonts.inter(
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                   ),
                  ),
                 ],
                ],
               ),
              ),
             ),
            );
           }),

           // Text after move up
           // Obx(() {
           //  return AnimatedOpacity(
           //   opacity: controller.showFinalName.value ? 1 : 0,
           //   duration: const Duration(milliseconds: 800),
           //   curve: Curves.easeInOut,
           //   child: Padding(
           //    padding: const EdgeInsets.only(top: 200),
           //    child: RichText(
           //     textAlign: TextAlign.center,
           //     text: TextSpan(
           //      children: [
           //       TextSpan(
           //        text: "Hey there!\n",
           //        style: GoogleFonts.inter(
           //         fontWeight: FontWeight.w600,
           //         fontSize: 30,
           //         color: Colors.white,
           //        ),
           //       ),
           //       TextSpan(
           //        text: "I am ",
           //        style: GoogleFonts.inter(
           //         fontWeight: FontWeight.w600,
           //         fontSize: 30,
           //         color: Colors.white,
           //        ),
           //       ),
           //       TextSpan(
           //        text: "Minmo.",
           //        style: GoogleFonts.inter(
           //         fontWeight: FontWeight.w600,
           //         fontSize: 30,
           //         color: const Color(0xff2FD5C9),
           //        ),
           //       ),
           //      ],
           //     ),
           //    ),
           //   ),
           //  );
           // }),
           //
           // if (controller.page.value == 1 ||controller.page.value == 2 )
           //  Padding(
           //    padding: const EdgeInsets.only(top: 300),
           //    child: Stack(
           //    alignment: Alignment.center,
           //     children: [
           //      // --- 1. "What should I call you?" ---
           //      Obx(() => AnimatedOpacity(
           //       opacity: controller.showQuestion.value ? 1.0 : 0.0,
           //       duration: const Duration(milliseconds: 800),
           //
           //       child: Padding(
           //
           //         padding: EdgeInsets.all(0),
           //         child: Column(
           //          mainAxisAlignment: MainAxisAlignment.center,
           //          children: [
           //           Text(
           //            "What should I call \n  you?",
           //            textAlign: TextAlign.center,
           //            style: GoogleFonts.inter(
           //             color: Colors.white,
           //             fontSize: 28,
           //             fontWeight: FontWeight.w600,
           //            ),
           //           ),
           //           const SizedBox(height: 20),
           //
           //           // --- 1a. TextField for user to enter name ---
           //           AnimatedOpacity(
           //            opacity: controller.page.value == 1 ? 1.0 : 0.0,
           //            duration: const Duration(milliseconds: 500),
           //            child: SizedBox(
           //             width: 200,
           //             child: TextField(
           //              controller: controller.nameController,
           //              onChanged: controller.onNameEntered,
           //              onSubmitted: (_) => controller.onNameSubmitted(),
           //              textAlign: TextAlign.center,
           //              style: GoogleFonts.inter(
           //               color: const Color(0xFF29E5CC),
           //               fontSize: 26,
           //               fontWeight: FontWeight.w600,
           //              ),
           //              decoration: InputDecoration(
           //               hintText: "Name",
           //               hintStyle: GoogleFonts.inter(
           //                color: const Color(0xFF5A5A5A),
           //                fontSize: 26,
           //                fontWeight: FontWeight.w400,
           //               ),
           //               enabledBorder: const UnderlineInputBorder(
           //                borderSide: BorderSide(color: Colors.white24),
           //               ),
           //               focusedBorder: const UnderlineInputBorder(
           //                borderSide: BorderSide(color: Colors.white),
           //               ),
           //              ),
           //             ),
           //            ),
           //           ),
           //          ],
           //         ),
           //       ),
           //      )),
           //
           //
           //      SizedBox(
           //       height: 100,
           //       child: Stack(
           //        children: [
           //         // --- Moving User Name ---
           //         Obx(() => AnimatedPositioned(
           //          duration: const Duration(milliseconds: 1500),
           //          curve: Curves.easeInOut,
           //          top: controller.showFinalName.value ? 5 : 130,   // 10px from top after animation
           //          right: controller.showFinalName.value ? 100 : null, // 30px from right
           //          left: controller.showFinalName.value ? null : 0,   // Center before animation
           //          width: controller.showFinalName.value ? null : 300,
           //          child: Center(
           //           child: Text(
           //            controller.showFinalName.value ? controller.enteredName.value : "",
           //            style: const TextStyle(
           //             fontSize: 26,
           //             fontWeight: FontWeight.w600,
           //             color: Color(0xFF29E5CC),
           //            ),
           //           ),
           //          ),
           //         )),
           //        ],
           //       ),
           //      ),
           //
           //      Obx(() => controller.showFinalName.value
           //          ? AnimatedSlideFade(
           //       delay: const Duration(milliseconds: 600),
           //       child: const Text(
           //        "Hey",
           //        style: TextStyle(
           //         fontSize: 32,
           //         fontWeight: FontWeight.w600,
           //         color: Colors.white,
           //        ),
           //       ),
           //      )
           //          : const SizedBox.shrink()),
           //     ],
           //    ),
           //  ),

           // --- INTRO "Hey there! I am Minmo." ---
           Obx(() {
            return AnimatedOpacity(
             opacity: controller.page.value == 0 && controller.showHey.value ? 1 : 0,
             duration: const Duration(milliseconds: 800),
             child: Padding(
              padding: const EdgeInsets.only(top: 200),
              child: RichText(
               textAlign: TextAlign.center,
               text: TextSpan(
                children: [
                 TextSpan(
                  text: "Hey there!\n",
                  style: GoogleFonts.inter(
                   fontWeight: FontWeight.w600,
                   fontSize: 30,
                   color: Colors.white,
                  ),
                 ),
                 TextSpan(
                  text: "I am ",
                  style: GoogleFonts.inter(
                   fontWeight: FontWeight.w600,
                   fontSize: 30,
                   color: Colors.white,
                  ),
                 ),
                 TextSpan(
                  text: "Minmo.",
                  style: GoogleFonts.inter(
                   fontWeight: FontWeight.w600,
                   fontSize: 30,
                   color: const Color(0xff2FD5C9),
                  ),
                 ),
                ],
               ),
              ),
             ),
            );
           }),

           //
           // if (controller.page.value == 1)
           //  Padding(
           //   padding: const EdgeInsets.only(top: 450),
           //   child: Column(
           //    children: [
           //     Obx(() => AnimatedOpacity(
           //      opacity: controller.showQuestion.value ? 1 : 0,
           //      duration: const Duration(milliseconds: 800),
           //      child: Column(
           //       children: [
           //        Text(
           //         "What should I call you?",
           //         textAlign: TextAlign.center,
           //         style: GoogleFonts.inter(
           //          color: Colors.white,
           //          fontSize: 28,
           //          fontWeight: FontWeight.w600,
           //         ),
           //        ),
           //        const SizedBox(height: 20),
           //        SizedBox(
           //         width: 200,
           //         child: TextField(
           //          controller: controller.nameController,
           //          onChanged: controller.onNameEntered,
           //          onSubmitted: (_) => controller.onNameSubmitted(),
           //          textAlign: TextAlign.center,
           //          style: GoogleFonts.inter(
           //           color: const Color(0xFF29E5CC),
           //           fontSize: 30,
           //           fontWeight: FontWeight.w600,
           //          ),
           //          decoration: InputDecoration(
           //           hintText: "Name",
           //           hintStyle: GoogleFonts.inter(
           //            color: const Color(0xFF5A5A5A),
           //            fontSize: 26,
           //           ),
           //           enabledBorder: const UnderlineInputBorder(
           //            borderSide: BorderSide(color: Colors.white24),
           //           ),
           //           focusedBorder: const UnderlineInputBorder(
           //            borderSide: BorderSide(color: Colors.white),
           //           ),
           //          ),
           //         ),
           //        ),
           //       ],
           //      ),
           //     )),
           //    ],
           //   ),
           //  ),
           //
           //
           // // Hey + Name (page 2)
           // if (controller.page.value == 2)
           //  Padding(
           //   padding: const EdgeInsets.only(top: 200),
           //   child: Stack(
           //    clipBehavior: Clip.none,
           //    children: [
           //     // Name moving up
           //     Obx(() => AnimatedPositioned(
           //      duration: const Duration(milliseconds: 1500),
           //      curve: Curves.easeInOut,
           //      top: controller.showNameOnTop.value ? 0 : 300,
           //      left: controller.showNameOnTop.value ? 80 : 20,
           //      child: Text(
           //       "${controller.enteredName.value}!",
           //       style: const TextStyle(
           //        fontSize: 30,
           //        fontWeight: FontWeight.w600,
           //        color: Color(0xFF29E5CC),
           //       ),
           //      ),
           //     )),
           //
           //     // Hey word
           //     Obx(() => AnimatedOpacity(
           //      opacity: controller.showHey.value ? 1.0 : 0.0,
           //      duration: const Duration(milliseconds: 500),
           //      child: Positioned(
           //       top: controller.showNameOnTop.value ? 0 : 300,
           //       left: controller.showNameOnTop.value ? 20 : 70,
           //       child: const Text(
           //        "Hey",
           //        style: TextStyle(
           //         fontSize: 30,
           //         fontWeight: FontWeight.w600,
           //         color: Colors.white,
           //        ),
           //       ),
           //      ),
           //     )),
           //    ],
           //   ),
           //  ),
           if (controller.page.value == 1)
            Padding(
             padding: const EdgeInsets.only(top: 450),
             child: Obx(() => AnimatedOpacity(
              opacity: controller.showQuestion.value ? 1 : 0,
              duration: const Duration(milliseconds: 800),
              child: Column(
               children: [
                Text(
                 "What should I call you?",
                 textAlign: TextAlign.center,
                 style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                 ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                 width: 200,
                 child: TextField(
                  controller: controller.nameController,
                  onChanged: controller.onNameEntered,
                  onSubmitted: (_) => controller.onNameSubmitted(),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                   color: const Color(0xFF29E5CC),
                   fontSize: 30,
                   fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                   hintText: "Name",
                   hintStyle: GoogleFonts.inter(
                    color: const Color(0xFF5A5A5A),
                    fontSize: 26,
                   ),
                   enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white24),
                   ),
                   focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                   ),
                  ),
                 ),
                ),
               ],
              ),
             )),
            ),


           if (controller.page.value == 2)
            Padding(
             padding: const EdgeInsets.only(top: 200),
             child: Stack(
              clipBehavior: Clip.none,
              children: [
               // Name moving up
               Obx(() => AnimatedPositioned(
                duration: const Duration(milliseconds: 1500),
                curve: Curves.easeInOut,
                top: controller.showNameOnTop.value ? 0 : 300,
                left: controller.showNameOnTop.value ? 80 : 20,
                child: Text(
                 "${controller.enteredName.value}!",
                 style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF29E5CC),
                 ),
                ),
               )),

               // Hey word
               Obx(() => AnimatedOpacity(
                opacity: controller.showHey.value ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 500),
                child: Positioned(
                 top: controller.showNameOnTop.value ? 0 : 300,
                 left: controller.showNameOnTop.value ? 20 : 70,
                 child: const Text(
                  "Hey",
                  style: TextStyle(
                   fontSize: 30,
                   fontWeight: FontWeight.w600,
                   color: Colors.white,
                  ),
                 ),
                ),
               )),
              ],
             ),
            ),

           if (controller.page.value == 3)
            Obx(() => AnimatedPositioned(
             duration: const Duration(milliseconds: 800),
             curve: Curves.easeInOut,
             top: controller.moveLetsGetStartedUp.value
                 ? 150 // moved up position
                 : 300, // original position
             left: 0,
             right: 0,
             child: AnimatedOpacity(
              opacity: controller.showLetsGetStarted.value ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              child: Text(
               "Let's get started",
               textAlign: TextAlign.center,
               style: GoogleFonts.inter(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.white,
               ),
              ),
             ),
            )),
           Obx(() => AnimatedPositioned(
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeInOut,
            bottom: controller.showContinueWithPhone.value ? 50 : -60,
            left: 20,
            right: 20,
            child: ElevatedButton(
             onPressed: () {
              print("Continue with Phone pressed");
             },
             style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
               borderRadius: BorderRadius.circular(8),
              ),
             ),
             child: const Text(
              "Continue with Phone Number",
              style: TextStyle(fontSize: 18, color: Colors.white),
             ),
            ),
           )),

           // if (controller.page.value == 2)
           //  Padding(
           //   padding: const EdgeInsets.only(top: 200),
           //   child: Stack(
           //    clipBehavior: Clip.none,
           //    children: [
           //     // Name moving up
           //     Obx(() => AnimatedPositioned(
           //      duration: const Duration(milliseconds: 1500),
           //      curve: Curves.easeInOut,
           //      top: controller.showNameOnTop.value ? 0 : 300,
           //      left: controller.showNameOnTop.value ? 60 : 0,
           //      child: Text(
           //       "${controller.enteredName.value}!",
           //       style: const TextStyle(
           //        fontSize: 30,
           //        fontWeight: FontWeight.w600,
           //        color: Color(0xFF29E5CC),
           //       ),
           //      ),
           //     )),
           //
           //     // Hey word appearing after name animation
           //     Obx(() => AnimatedOpacity(
           //      opacity: controller.showHey.value ? 1.0 : 0.0,
           //      duration: const Duration(milliseconds: 500),
           //      child: Positioned(
           //       top: 0, // same as name top position
           //       left: 0,
           //       child: Text(
           //        "Hey   ",
           //        style: const TextStyle(
           //         fontSize: 30,
           //         fontWeight: FontWeight.w600,
           //         color: Colors.white,
           //        ),
           //       ),
           //      ),
           //     )),
           //    ],
           //   ),
           //  ),
           //


           // if (controller.page.value == 2)
           //  Padding(
           //   padding: const EdgeInsets.only(top: 200),
           //   child: Stack(
           //    clipBehavior: Clip.none,
           //    children: [
           //     // Name moving up
           //     Obx(() => AnimatedPositioned(
           //      duration: const Duration(milliseconds: 1500),
           //      curve: Curves.easeInOut,
           //      top: controller.showNameOnTop.value ? 0 : 300,
           //      left: controller.showNameOnTop.value ? 80 : 20, // moved slightly right
           //      child: Text(
           //       "${controller.enteredName.value}!",
           //       style: const TextStyle(
           //        fontSize: 30,
           //        fontWeight: FontWeight.w600,
           //        color: Color(0xFF29E5CC),
           //       ),
           //      ),
           //     )),
           //
           //     // Hey word appearing after name animation
           //     Obx(() => AnimatedOpacity(
           //      opacity: controller.showHey.value ? 1.0 : 0.0,
           //      duration: const Duration(milliseconds: 500),
           //      child: Positioned(
           //       top: controller.showNameOnTop.value ? 0 : 300, // same vertical movement as name
           //     //  left: controller.showNameOnTop.value ? 40 : -20, // moved slightly left
           //       left: controller.showNameOnTop.value ?  20 : 70,  // moved slightly more left
           //       child: const Text(
           //        "Hey",
           //        style: TextStyle(
           //         fontSize: 30,
           //         fontWeight: FontWeight.w600,
           //         color: Colors.white,
           //        ),
           //       ),
           //      ),
           //     )),
           //    ],
           //   ),
           //  ),



      ],
         ),
        ),







         ]
              )
      );
     }),
   ),
  );
 }
}


//
// if (controller.page.value == 2)
// Padding(
// padding: const EdgeInsets.only(top: 200),
// child: Stack(
// clipBehavior: Clip.none,
// children: [
// // Name moving up
// Obx(() => AnimatedPositioned(
// duration: const Duration(milliseconds: 1500),
// curve: Curves.easeInOut,
// top: controller.showNameOnTop.value ? 0 : 300,
// left: controller.showNameOnTop.value ? 80 : 20,
// child: Text(
// "${controller.enteredName.value}!",
// style: const TextStyle(
// fontSize: 30,
// fontWeight: FontWeight.w600,
// color: Color(0xFF29E5CC),
// ),
// ),
// )),
//
// // "Hey" word moving + fading
// Obx(() => AnimatedPositioned(
// duration: const Duration(milliseconds: 1500),
// curve: Curves.easeInOut,
// top: controller.showNameOnTop.value ? 0 : 300,
// left: controller.showNameOnTop.value ? 50 : -10, // Slightly left of the name
// child: AnimatedOpacity(
// opacity: controller.showHey.value ? 1.0 : 0.0,
// duration: const Duration(milliseconds: 500),
// child: const Text(
// "Hey",
// style: TextStyle(
// fontSize: 30,
// fontWeight: FontWeight.w600,
// color: Colors.white,
// ),
// ),
// ),
// )),
// ],
// ),
// ),



