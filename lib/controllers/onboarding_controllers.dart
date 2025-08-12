
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
 import 'dart:async';

 import 'package:get/get.dart';
import 'package:flutter/material.dart';

// class OnboardingController extends GetxController {
//   RxBool isShrunk = false.obs;
//   RxInt page = 0.obs;
//
//   final nameController = TextEditingController();
//   RxString enteredName = ''.obs;
//   RxBool showFinalName = false.obs;
//   RxBool showGetStarted = false.obs;
//
//   @override
//   void onInit() {
//
//     Future.delayed(const Duration(seconds: 2), () => isShrunk.value = true);
//
//     Future.delayed(const Duration(seconds: 5), () => page.value = 1);
//     super.onInit();
//   }
//
//   void onNameEntered(String name) {
//     enteredName.value = name.trim();
//     if (enteredName.value.isNotEmpty) {
//
//       Future.delayed(const Duration(milliseconds: 20), () {
//         page.value = 2;
//         showFinalName.value = true;
//
//         Future.delayed(const Duration(seconds: 20), () {
//           showGetStarted.value = true;
//         });
//       });
//     }
//   }
// }



class OnboardingController extends GetxController {
  RxBool isShrunk = false.obs;
  RxInt page = 0.obs;

  final nameController = TextEditingController();
  RxString enteredName = ''.obs;
  RxBool showQuestion = true.obs;      // Controls "What should I call you?"
  RxBool showFinalName = false.obs;    // Controls name moving to top-right
  RxBool showHey = false.obs;
  RxBool isMovedUp = false.obs;
  late AnimationController animController;

  // Animations
  late Animation<double> shrinkAnim;    // 1 → 0 for shrink
  late Animation<double> moveUpAnim;    // 0 → 1 for vertical shift
  late Animation<double> fadeAnim;


  // @override
  // void onInit() {
  //   super.onInit();
  //
  //   // Step 0: Start logo shrink after 2 seconds
  //   Future.delayed(const Duration(seconds: 2), () {
  //     isShrunk.value = true;
  //   });
  //   Future.delayed(const Duration(milliseconds: 2000), () {
  //     isMovedUp.value = true;
  //
  //     // Step 2: After container moved up, show final name (fade-in)
  //     Future.delayed(const Duration(milliseconds: 800), () {
  //       showFinalName.value = true;
  //     });
  //   });
  //
  //   // Step 1: Switch to Page 0 -> Page 1 after 5 seconds
  //   Future.delayed(const Duration(seconds: 5), () {
  //     page.value = 1;
  //   });
  // }

  @override
  void onInit() {
    super.onInit();

    // Step 0: After 2 seconds start shrinking
    Future.delayed(const Duration(seconds: 2), () {
      isShrunk.value = true;

      // Step 1: After shrink animation duration (2s), move container up
      Future.delayed(const Duration(milliseconds: 2000), () {
        isMovedUp.value = true;

        // Step 2: After upward movement (0.8s), show the text
        Future.delayed(const Duration(milliseconds: 80), () {
          showFinalName.value = true;
        });
      });
    });

    // Your existing page update
    Future.delayed(const Duration(seconds: 5), () {
      page.value = 1;
    });
  }


  void onNameEntered(String name) {
    enteredName.value = name.trim();
  }

  void onNameSubmitted() {
    if (enteredName.value.isNotEmpty) {
      page.value = 2; // Temporary page for animation

      // Step 1: Move name upward
      showFinalName.value = true;

      // Step 2: After 1.5s fade out question
      Future.delayed(const Duration(milliseconds: 1500), () {
        showQuestion.value = false;
      });

      // Step 3: After question fades, show "Hey"
      Future.delayed(const Duration(milliseconds: 2300), () {
        showHey.value = true;
      });
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}














// class OnboardingController extends GetxController {
//   RxBool isShrunk = false.obs;
//   RxInt page = 0.obs;
//
//   final nameController = TextEditingController();
//   RxString enteredName = ''.obs;
//   RxBool showFinalName = false.obs;
//   RxBool showGetStarted = false.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//
//     // Step 1: Start shrink animation after 2 seconds
//     Future.delayed(const Duration(seconds: 2), () {
//       isShrunk.value = true;
//     });
//
//     // Step 2: After 3 seconds total, move to Page 1
//     Future.delayed(const Duration(seconds: 5), () {
//       page.value = 1;
//     });
//   }
//
//   void onNameEntered(String name) {
//     enteredName.value = name.trim();
//   }
//
//   // void onNameSubmitted() {
//   //   if (enteredName.value.isNotEmpty) {
//   //     // Step 3: Move to Page 2
//   //     page.value = 2;
//   //
//   //     // Step 4: Show animated name
//   //     showFinalName.value = true;
//   //
//   //     // Step 5: Show "Let's get started" after animation
//   //     Future.delayed(const Duration(seconds: 1), () {
//   //       showGetStarted.value = true;
//   //     });
//   //   }
//   //
//   // }
//
//   void onNameSubmitted() {
//     if (enteredName.value.isNotEmpty) {
//       // ✅ Move to Page 2: Show "Hey {name}!"
//       page.value = 2;
//
//       // ✅ Start fade-in for name
//       showFinalName.value = true;
//
//       // ✅ After 3 seconds → Show "Let's get started" on Page 3
//       Future.delayed(const Duration(seconds: 3), () {
//         page.value = 3;
//         showGetStarted.value = true;
//
//         // ✅ After 1 more second → Move to next onboarding screen (Page 4)
//         Future.delayed(const Duration(seconds: 1), () {
//           page.value = 4;
//         });
//       });
//     }
//   }
//
//   @override
//   void onClose() {
//     nameController.dispose();
//     super.onClose();
//   }
// }



