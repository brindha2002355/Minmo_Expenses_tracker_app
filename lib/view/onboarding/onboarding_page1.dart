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

class OnboardingPage extends StatelessWidget {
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
      child: Stack(
      alignment: Alignment.center,
      children: [
      Obx(() => AnimatedPositioned(
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOut,
      top: controller.showFinalName.value ? 100 : 50,
      child: AnimatedContainer(
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOut,
      width: controller.isShrunk.value ? 100 : screenSize.width,
      height: controller.isShrunk.value ? 100 : screenSize.height,
      decoration: BoxDecoration(
      gradient: const LinearGradient(
      colors: [Color(0xFF12C6AD), Color(0xFF29E5CC)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(
      controller.isShrunk.value ? 32 : 0,
      ),
      ),
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Image.asset(
      "assets/Frame.png",
      height: controller.isShrunk.value ? 39 : 100,
      width: controller.isShrunk.value ? 62 : 150,
      ),
      if (!controller.isShrunk.value) ...[
      const SizedBox(height: 16),
      Text(
      "minmo",
      style: GoogleFonts.inter(
      fontSize: 32,
      fontWeight: FontWeight.w600,
      color: Colors.white,
      ),
      ),
      ]
      ],
      ),
      ),
      )),
      ],
      ),
      ),


           //     AnimatedPadding(
          //  duration: const Duration(milliseconds: 1200),
          //  curve: Curves.easeInOut,
          //  padding: EdgeInsets.only(
          //   top: controller.isShrunk.value ? 100 : 0,
          //  ),
          //   child: AnimatedContainer(
          //    duration: const Duration(milliseconds: 1200),
          //    curve: Curves.easeInOut,
          //
          //    width: controller.isShrunk.value ? 100 : screenSize.width,
          //    height: controller.isShrunk.value ? 100 : screenSize.height,
          //    decoration: BoxDecoration(
          //     gradient: const LinearGradient(
          //      colors: [Color(0xFF12C6AD), Color(0xFF29E5CC)],
          //      begin: Alignment.topLeft,
          //      end: Alignment.bottomRight,
          //     ),
          //     borderRadius: BorderRadius.circular(controller.isShrunk.value ? 32 : 0),
          //    ),
          //    child: Column(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     mainAxisSize: MainAxisSize.min,
          //     children: [
          //
          //      Image.asset(
          //       "assets/Frame.png",
          //       height: controller.isShrunk.value ? 39 : 100,
          //       width: controller.isShrunk.value ? 62 : 150,
          //      ),
          //
          //      if (!controller.isShrunk.value) ...[
          //       const SizedBox(height: 16),
          //       Text(
          //        "minmo",
          //        style: GoogleFonts.inter(
          //         fontSize: 32,
          //         fontWeight: FontWeight.w600,
          //         color: Colors.white,
          //        ),
          //       ),
          //      ],
          //     ],
          //    ),
          //   ),
          // )



          const SizedBox(height: 50),


          if (page == 0)
           RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
             style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white,
             ),
             children: [
              TextSpan(text: "Hey there!\n",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 30,color:Color(0xFFFFFFFF) )),
              TextSpan(
               text: "I am ",style: GoogleFonts.inter(fontWeight: FontWeight.w600,fontSize: 30,color:Color(0xFFFFFFFF) ),
              ),
              TextSpan(
               text: "Minmo.",
               style: TextStyle(color: Color(0xff2FD5C9),fontWeight: FontWeight.w600,fontSize: 30),
              ),
             ],
            ),
           ),






          if (controller.page.value == 1 || controller.page.value == 2)
           SizedBox(
            height: 200,
            child: Stack(
             alignment: Alignment.center,
             children: [
              // --- 1. "What should I call you?" ---
              Obx(() => AnimatedOpacity(
               opacity: controller.showQuestion.value ? 1.0 : 0.0,
               duration: const Duration(milliseconds: 800),
               child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 Text(
                  "What should I call \n  you?",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                   color: Colors.white,
                   fontSize: 28,
                   fontWeight: FontWeight.w600,
                  ),
                 ),
                 const SizedBox(height: 20),

                 // --- 1a. TextField for user to enter name ---
                 AnimatedOpacity(
                  opacity: controller.page.value == 1 ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: SizedBox(
                   width: 200,
                   child: TextField(
                    controller: controller.nameController,
                    onChanged: controller.onNameEntered,
                    onSubmitted: (_) => controller.onNameSubmitted(),
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                     color: const Color(0xFF29E5CC),
                     fontSize: 26,
                     fontWeight: FontWeight.w600,
                    ),
                    decoration: InputDecoration(
                     hintText: "Name",
                     hintStyle: GoogleFonts.inter(
                      color: const Color(0xFF5A5A5A),
                      fontSize: 26,
                      fontWeight: FontWeight.w400,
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
                 ),
                ],
               ),
              )),


                SizedBox(
                height: 100,
                child: Stack(
                children: [
                // --- Moving User Name ---
                Obx(() => AnimatedPositioned(
                duration: const Duration(milliseconds: 1500),
                curve: Curves.easeInOut,
                top: controller.showFinalName.value ? 5 : 130,   // 10px from top after animation
                right: controller.showFinalName.value ? 100 : null, // 30px from right
                left: controller.showFinalName.value ? null : 0,   // Center before animation
                width: controller.showFinalName.value ? null : 300,
                child: Center(
                child: Text(
                controller.showFinalName.value ? controller.enteredName.value : "",
      style: const TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.w600,
      color: Color(0xFF29E5CC),
      ),
      ),
      ),
      )),
      ],
      ),
      ),

              Obx(() => controller.showFinalName.value
                  ? AnimatedSlideFade(
               delay: const Duration(milliseconds: 600),
               child: const Text(
                "Hey",
                style: TextStyle(
                 fontSize: 32,
                 fontWeight: FontWeight.w600,
                 color: Colors.white,
                ),
               ),
              )
                  : const SizedBox.shrink()),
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


// if (page == 1)
//  Padding(
//   padding: const EdgeInsets.symmetric(horizontal: 32),
//   child: Column(
//    children: [
//      Text(
//      "What should I call you?",
//      textAlign: TextAlign.center,
//      style: GoogleFonts.inter(color: Color(0xFFFFFFFF),fontSize: 30,fontWeight: FontWeight.w600),
//     ),
//     const SizedBox(height: 20),
//     TextField(
//      controller: controller.nameController,
//      onChanged: controller.onNameEntered,
//      onSubmitted: (_) => controller.onNameSubmitted(),
//      textInputAction: TextInputAction.done,
//      style:  GoogleFonts.inter(color: Color(0xFF29E5CC),fontSize: 30,fontWeight: FontWeight.w600),
//      textAlign: TextAlign.center,
//      decoration:  InputDecoration(
//       hintText: "Name",
//       hintStyle: GoogleFonts.inter(color: Color(0XFF5A5A5A),fontSize: 30,fontWeight: FontWeight.w400),
//       enabledBorder: UnderlineInputBorder(
//        borderSide: BorderSide(color: Colors.white24),
//       ),
//       focusedBorder: UnderlineInputBorder(
//        borderSide: BorderSide(color: Colors.white),
//       ),
//      ),
//     ),
//    ],
//   ),
//  ),



// if (page == 2)
//  Column(
//   children: [
//    Obx(() => AnimatedOpacity(
//     opacity: controller.showFinalName.value ? 1.0 : 0.0,
//     duration: const Duration(milliseconds: 1000),
//     curve: Curves.easeInOut,
//     child: AnimatedSlide(
//      duration: const Duration(milliseconds: 1000),
//      offset: controller.showFinalName.value ? Offset(0, 0) : Offset(0, 1),
//      child: Text(
//       "Hey ${controller.enteredName.value}!",
//       style: const TextStyle(
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//        color: Color(0xFF29E5CC),
//       ),
//      ),
//     ),
//    )),
//   ],
//  ),
//
//
// if (page == 3)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showGetStarted.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 800),
//   curve: Curves.easeInOut,
//   child: const Text(
//    "Let’s get started",
//    style: TextStyle(
//     fontSize: 24,
//     color: Colors.white,
//     fontWeight: FontWeight.w500,
//    ),
//   ),
//  )),

// ... (inside your StatelessWidget or StatefulWidget build method)

// if (page == 1)
//  Center(
//   child: Padding(
//    padding: const EdgeInsets.symmetric(horizontal: 32),
//    child: Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//      Text(
//       "What should I call you?",
//       textAlign: TextAlign.center,
//       style: GoogleFonts.inter(
//        color: const Color(0xFFFFFFFF),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//      ),
//      const SizedBox(height: 20),
//      TextField(
//       controller: controller.nameController,
//       onChanged: controller.onNameEntered,
//       onSubmitted: (_) => controller.onNameSubmitted(),
//       textInputAction: TextInputAction.done,
//       style: GoogleFonts.inter(
//        color: const Color(0xFF29E5CC),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//       textAlign: TextAlign.center,
//       decoration: InputDecoration(
//        hintText: "Name",
//        hintStyle: GoogleFonts.inter(
//         color: const Color(0XFF5A5A5A),
//         fontSize: 30,
//         fontWeight: FontWeight.w400,
//        ),
//        enabledBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white24),
//        ),
//        focusedBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white),
//        ),
//       ),
//      ),
//     ],
//    ),
//   ),
//  ),
//
// if (page == 2)
//   Center(
//   child: Obx(() => AnimatedOpacity(
//    opacity: controller.showFinalName.value ? 1.0 : 0.0,
//    duration: const Duration(milliseconds: 1000),
//    child: AnimatedSlide(
//     duration: const Duration(milliseconds: 1000),
//     offset: controller.showFinalName.value
//         ? const Offset(0, 0)
//         : const Offset(0, 0.5),
//     child: Text(
//      "Hey ${controller.enteredName.value}!",
//      style: const TextStyle(
//       fontSize: 30,
//       fontWeight: FontWeight.w600,
//       color: Color(0xFF29E5CC),
//      ),
//     ),
//    ),
//   )),
//  ),
//
//  if (controller.page.value == 3)
//   Center(
//   child: Obx(() => AnimatedOpacity(
//    opacity: controller.showGetStarted.value ? 1.0 : 0.0,
//    duration: const Duration(milliseconds: 800),
//    child: const Text(
//     "Let’s get started",
//     style: TextStyle(
//      fontSize: 24,
//      color: Colors.white,
//      fontWeight: FontWeight.w500,
//     ),
//    ),
//   )),
//  ),

// if (controller.page.value == 1)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showQuestion.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 500),
//   child: Padding(
//    padding: const EdgeInsets.symmetric(horizontal: 32),
//    child: Column(
//     children: [
//      Text(
//       "What should I call you?",
//       textAlign: TextAlign.center,
//       style: GoogleFonts.inter(
//        color: Colors.white,
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//      ),
//      const SizedBox(height: 20),
//      TextField(
//       controller: controller.nameController,
//       onChanged: controller.onNameEntered,
//       onSubmitted: (_) => controller.onNameSubmitted(),
//       textInputAction: TextInputAction.done,
//       style: GoogleFonts.inter(
//        color: const Color(0xFF29E5CC),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//       textAlign: TextAlign.center,
//       decoration: InputDecoration(
//        hintText: "Name",
//        hintStyle: GoogleFonts.inter(
//         color: const Color(0XFF5A5A5A),
//         fontSize: 30,
//         fontWeight: FontWeight.w400,
//        ),
//        enabledBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white24),
//        ),
//        focusedBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white),
//        ),
//       ),
//      ),
//     ],
//    ),
//   ),
//  )),
//
// if (controller.page.value == 2)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showFinalName.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 800),
//   child: AnimatedSlide(
//    duration: const Duration(milliseconds: 800),
//    offset: controller.showFinalName.value
//        ? const Offset(0, 0)
//        : const Offset(0, 0.5),
//    child: Text(
//     "Hey ${controller.enteredName.value}!",
//     style: const TextStyle(
//      fontSize: 30,
//      fontWeight: FontWeight.w600,
//      color: Color(0xFF29E5CC),
//     ),
//    ),
//   ),
//  )),
//
// if (controller.page.value == 3)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showGetStarted.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 800),
//   child: const Text(
//    "Let’s get started",
//    style: TextStyle(
//     fontSize: 24,
//     color: Colors.white,
//     fontWeight: FontWeight.w500,
//    ),
//   ),
//  )),
// if (controller.page.value == 1)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showQuestion.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 800),
//   child: Padding(
//    padding: const EdgeInsets.symmetric(horizontal: 32),
//    child: Column(
//     children: [
//      Text(
//       "What should I call you?",
//       textAlign: TextAlign.center,
//       style: GoogleFonts.inter(
//        color: Colors.white,
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//      ),
//      const SizedBox(height: 20),
//      TextField(
//       controller: controller.nameController,
//       onChanged: controller.onNameEntered,
//       onSubmitted: (_) => controller.onNameSubmitted(),
//       textInputAction: TextInputAction.done,
//       style: GoogleFonts.inter(
//        color: const Color(0xFF29E5CC),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//       textAlign: TextAlign.center,
//       decoration: InputDecoration(
//        hintText: "Name",
//        hintStyle: GoogleFonts.inter(
//         color: const Color(0XFF5A5A5A),
//         fontSize: 30,
//         fontWeight: FontWeight.w400,
//        ),
//        enabledBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white24),
//        ),
//        focusedBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white),
//        ),
//       ),
//      ),
//     ],
//    ),
//   ),
//  )),

// PAGE 2 → Stack for movement + "Hey name!"

// if (page == 1)
//  Center(
//   child: Padding(
//    padding: const EdgeInsets.symmetric(horizontal: 32),
//    child: Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//      Text(
//       "What should I call you?",
//       textAlign: TextAlign.center,
//       style: GoogleFonts.inter(
//        color: const Color(0xFFFFFFFF),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//      ),
//      const SizedBox(height: 20),
//      TextField(
//       controller: controller.nameController,
//       onChanged: controller.onNameEntered,
//       onSubmitted: (_) => controller.onNameSubmitted(),
//       textInputAction: TextInputAction.done,
//       style: GoogleFonts.inter(
//        color: const Color(0xFF29E5CC),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//       textAlign: TextAlign.center,
//       decoration: InputDecoration(
//        hintText: "Name",
//        hintStyle: GoogleFonts.inter(
//         color: const Color(0XFF5A5A5A),
//         fontSize: 30,
//         fontWeight: FontWeight.w400,
//        ),
//        enabledBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white24),
//        ),
//        focusedBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white),
//        ),
//       ),
//      ),
//     ],
//    ),
//   ),
//  ),
//
// if (page == 2)
//   Center(
//   child: Obx(() => AnimatedOpacity(
//    opacity: controller.showFinalName.value ? 1.0 : 0.0,
//    duration: const Duration(milliseconds: 1000),
//    child: AnimatedSlide(
//     duration: const Duration(milliseconds: 1000),
//     offset: controller.showFinalName.value
//         ? const Offset(0, 0)
//         : const Offset(0, 0.5),
//     child: Text(
//      "Hey ${controller.enteredName.value}!",
//      style: const TextStyle(
//       fontSize: 30,
//       fontWeight: FontWeight.w600,
//       color: Color(0xFF29E5CC),
//      ),
//     ),
//    ),
//   )),
//  ),
//
//  if (controller.page.value == 3)
//   Center(
//   child: Obx(() => AnimatedOpacity(
//    opacity: controller.showGetStarted.value ? 1.0 : 0.0,
//    duration: const Duration(milliseconds: 800),
//    child: const Text(
//     "Let’s get started",
//     style: TextStyle(
//      fontSize: 24,
//      color: Colors.white,
//      fontWeight: FontWeight.w500,
//     ),
//    ),
//   )),
//  ),

// if (controller.page.value == 1)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showQuestion.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 500),
//   child: Padding(
//    padding: const EdgeInsets.symmetric(horizontal: 32),
//    child: Column(
//     children: [
//      Text(
//       "What should I call you?",
//       textAlign: TextAlign.center,
//       style: GoogleFonts.inter(
//        color: Colors.white,
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//      ),
//      const SizedBox(height: 20),
//      TextField(
//       controller: controller.nameController,
//       onChanged: controller.onNameEntered,
//       onSubmitted: (_) => controller.onNameSubmitted(),
//       textInputAction: TextInputAction.done,
//       style: GoogleFonts.inter(
//        color: const Color(0xFF29E5CC),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//       textAlign: TextAlign.center,
//       decoration: InputDecoration(
//        hintText: "Name",
//        hintStyle: GoogleFonts.inter(
//         color: const Color(0XFF5A5A5A),
//         fontSize: 30,
//         fontWeight: FontWeight.w400,
//        ),
//        enabledBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white24),
//        ),
//        focusedBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white),
//        ),
//       ),
//      ),
//     ],
//    ),
//   ),
//  )),
//
// if (controller.page.value == 2)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showFinalName.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 800),
//   child: AnimatedSlide(
//    duration: const Duration(milliseconds: 800),
//    offset: controller.showFinalName.value
//        ? const Offset(0, 0)
//        : const Offset(0, 0.5),
//    child: Text(
//     "Hey ${controller.enteredName.value}!",
//     style: const TextStyle(
//      fontSize: 30,
//      fontWeight: FontWeight.w600,
//      color: Color(0xFF29E5CC),
//     ),
//    ),
//   ),
//  )),
//
// if (controller.page.value == 3)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showGetStarted.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 800),
//   child: const Text(
//    "Let’s get started",
//    style: TextStyle(
//     fontSize: 24,
//     color: Colors.white,
//     fontWeight: FontWeight.w500,
//    ),
//   ),
//  )),
// if (controller.page.value == 1)
//  Obx(() => AnimatedOpacity(
//   opacity: controller.showQuestion.value ? 1.0 : 0.0,
//   duration: const Duration(milliseconds: 800),
//   child: Padding(
//    padding: const EdgeInsets.symmetric(horizontal: 32),
//    child: Column(
//     children: [
//      Text(
//       "What should I call you?",
//       textAlign: TextAlign.center,
//       style: GoogleFonts.inter(
//        color: Colors.white,
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//      ),
//      const SizedBox(height: 20),
//      TextField(
//       controller: controller.nameController,
//       onChanged: controller.onNameEntered,
//       onSubmitted: (_) => controller.onNameSubmitted(),
//       textInputAction: TextInputAction.done,
//       style: GoogleFonts.inter(
//        color: const Color(0xFF29E5CC),
//        fontSize: 30,
//        fontWeight: FontWeight.w600,
//       ),
//       textAlign: TextAlign.center,
//       decoration: InputDecoration(
//        hintText: "Name",
//        hintStyle: GoogleFonts.inter(
//         color: const Color(0XFF5A5A5A),
//         fontSize: 30,
//         fontWeight: FontWeight.w400,
//        ),
//        enabledBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white24),
//        ),
//        focusedBorder: const UnderlineInputBorder(
//         borderSide: BorderSide(color: Colors.white),
//        ),
//       ),
//      ),
//     ],
//    ),
//   ),
//  )),

// PAGE 2 → Stack for movement + "Hey name!"

//  SizedBox(height: 150),
// AnimatedContainer(
//  duration: const Duration(milliseconds: 1200),
//  curve: Curves.easeInOut,
//  width: controller.isShrunk.value ? 120 : screenSize.width,
//  height: controller.isShrunk.value ? 120 : screenSize.height,
//  decoration: BoxDecoration(
//   gradient: const LinearGradient(
//    colors: [Color(0xFF12C6AD), Color(0xFF29E5CC)],
//    begin: Alignment.topLeft,
//    end: Alignment.bottomRight,
//   ),
//   borderRadius: BorderRadius.circular(controller.isShrunk.value ? 32 : 0),
//  ),
//  child: Center(
//   child:
//       Image.asset("assets/Frame.png", height: 69,width: 109,),
//    //  Text("minmo",style: GoogleFonts.inter(fontSize: 32,fontWeight: FontWeight.w600,color: Color(0xffFFFFFF)),)
//
//
//  ),
// ),