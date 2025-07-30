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
SizedBox(height: 20,),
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
          Obx(() => AnimatedAlign(
           duration: const Duration(milliseconds: 1200),
           curve: Curves.easeInOut,
           alignment: controller.isShrunk.value ? Alignment.center : Alignment.center,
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
             borderRadius: BorderRadius.circular(controller.isShrunk.value ? 32 : 0),
            ),
            child: Center(
             child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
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
               ],
              ],
             ),
            ),
           ),
          )),



          const SizedBox(height: 40),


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

             Stack( // Use a Stack to layer your "pages"
             children: [
      // --- Page 1: "What should I call you?" and Name TextField ---
      Obx(() => AnimatedOpacity(
      opacity: controller.page.value == 1 ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 700), // Fade out duration for Page 1 content
      child: IgnorePointer( // Prevent interaction when fading out
      ignoring: controller.page.value != 1,
      child: Center(
      child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Text(
      "What should I call you?",
      textAlign: TextAlign.center,
      style: GoogleFonts.inter(color: const Color(0xFFFFFFFF), fontSize: 30, fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 20),
      TextField(
      controller: controller.nameController,
      onChanged: controller.onNameEntered,
      onSubmitted: (_) => controller.onNameSubmitted(),
      textInputAction: TextInputAction.done,
      style: GoogleFonts.inter(color: const Color(0xFF29E5CC), fontSize: 30, fontWeight: FontWeight.w600),
      textAlign: TextAlign.center,
      decoration: InputDecoration(
      hintText: "Name",
      hintStyle: GoogleFonts.inter(color: const Color(0XFF5A5A5A), fontSize: 30, fontWeight: FontWeight.w400),
      enabledBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.white24),
      ),
      focusedBorder: const UnderlineInputBorder(
      borderSide: BorderSide(color: Colors.white),
      ),
      ),
      ),
      ],
      ),
      ),
      ),
      ),
      )),

      // --- Page 2: "Hey [Name]!" ---
      // This will appear on top of Page 1 as Page 1 fades out
      Obx(() => AnimatedOpacity(
      // Page 2 becomes visible when controller.page.value is 2 or 3
      // (since Hey Name! fades out while Page 3 fades in)
      opacity: (controller.page.value == 2 || controller.page.value == 3) ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 1000), // Controls the fade of this entire layer
      child: IgnorePointer( // Prevent interaction when fading out
      ignoring: !(controller.page.value == 2 || controller.page.value == 3),
      child: Center(
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Obx(() => AnimatedOpacity(
      // This controls the internal fade of "Hey [name]!" itself
      opacity: controller.showFinalName.value ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOut,
      child: AnimatedSlide(
      duration: const Duration(milliseconds: 1000),
      // Adjust offset for a subtle slide-up from slightly below
      offset: controller.showFinalName.value ? const Offset(0, 0) : const Offset(0, 0.5),
      child: Text(
      "Hey ${controller.enteredName.value}!",
      style: const TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.w600,
      color: Color(0xFF29E5CC),
      ),
      ),
      ),
      )),
      ],
      ),
      ),
      ),
      )),

      // --- Page 3: "Let's get started" and Buttons ---
      // This will appear on top of Page 2 (and effectively Page 1)
      Obx(() => AnimatedOpacity(
      opacity: controller.page.value == 3 ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 800), // Fade in duration for Page 3 content
      child: IgnorePointer( // Prevent interaction when fading out
      ignoring: controller.page.value != 3,
      child: Center(
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      Obx(() => AnimatedOpacity(
      // This controls the internal fade of "Let's get started" itself
      opacity: controller.showGetStarted.value ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOut,
      child: const Text(
      "Let’s get started",
      style: TextStyle(
      fontSize: 24,
      color: Colors.white,
      fontWeight: FontWeight.w500,
      ),
      ),
      )),


         ],
        ),
      ),
      ),
      ),
      ),
      ]
      )
      ]
      )
      );
     }),
   ),
  );
 }
}
