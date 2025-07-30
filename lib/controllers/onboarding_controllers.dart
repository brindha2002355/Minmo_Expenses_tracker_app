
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
  RxBool showQuestion = true.obs;
  final nameController = TextEditingController();
  RxString enteredName = ''.obs;
  RxBool showFinalName = false.obs; // Controls "Hey [name]!" visibility
  RxBool showGetStarted = false.obs; // Controls "Let's get started" visibility

  @override
  void onInit() {
    super.onInit();

    // Listen for changes in the name input for live preview
    nameController.addListener(() {
      enteredName.value = nameController.text;
    });

    // Step 1: Start shrink animation after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      isShrunk.value = true;
    });

    // Step 2: After 5 seconds total (3s after shrink starts), move to Page 1
    Future.delayed(const Duration(seconds: 5), () {
      page.value = 1;
    });
  }

  void onNameEntered(String name) {
    enteredName.value = name.trim();
  }



  void onNameSubmitted() {
    if (enteredName.value.isNotEmpty) {
      // 1. Immediately move to Page 2 to show "Hey [name]!"
      page.value = 2; // This will trigger the Page 1 content to start fading out

      // 2. Trigger the "Hey [name]!" fade-in and slide-up animation.
      showFinalName.value = true;
      showQuestion.value = false;

      // 3. After "Hey [name]!" has been visible for a set duration (e.g., 2 seconds):
      Future.delayed(const Duration(milliseconds: 2000), () {
        // Start fading out "Hey [name]!"
        showFinalName.value = false;

        // 4. After "Hey [name]!" starts fading out (e.g., after 500ms of its fade-out):
        Future.delayed(const Duration(milliseconds: 500), () {
          // 5. Transition to Page 3 for "Let's get started"
          page.value = 3;

          // 6. Trigger "Let's get started" fade-in
          showGetStarted.value = true;

          // 7. After "Let's get started" has appeared (e.g., 1 second after its fade-in completes):
          // Future.delayed(const Duration(milliseconds: 1000), () {
          //   // 8. Move to the next onboarding screen (Page 4)
          //   page.value = 4;
          // });
          Future.delayed(const Duration(milliseconds: 1000), () {
            Get.offAllNamed('/login'); // Or Get.toNamed(...) if you want to keep onboarding in the stack
          });
        });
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



