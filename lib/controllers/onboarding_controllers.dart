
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



// class OnboardingController extends GetxController {
//   RxBool isShrunk = false.obs;
//   RxInt page = 0.obs;
//
//   final nameController = TextEditingController();
//   RxString enteredName = ''.obs;
//   RxBool showQuestion = true.obs;      // Controls "What should I call you?"
//   RxBool showFinalName = false.obs;    // Controls name moving to top-right
//   RxBool showHey = false.obs;
//   RxBool isMovedUp = false.obs;
//   late AnimationController animController;
//
//   // Animations
//   late Animation<double> shrinkAnim;    // 1 → 0 for shrink
//   late Animation<double> moveUpAnim;    // 0 → 1 for vertical shift
//   late Animation<double> fadeAnim;
//
//
//   // @override
//   // void onInit() {
//   //   super.onInit();
//   //
//   //   // Step 0: Start logo shrink after 2 seconds
//   //   Future.delayed(const Duration(seconds: 2), () {
//   //     isShrunk.value = true;
//   //   });
//   //   Future.delayed(const Duration(milliseconds: 2000), () {
//   //     isMovedUp.value = true;
//   //
//   //     // Step 2: After container moved up, show final name (fade-in)
//   //     Future.delayed(const Duration(milliseconds: 800), () {
//   //       showFinalName.value = true;
//   //     });
//   //   });
//   //
//   //   // Step 1: Switch to Page 0 -> Page 1 after 5 seconds
//   //   Future.delayed(const Duration(seconds: 5), () {
//   //     page.value = 1;
//   //   });
//   // }
//
//   // @override
//   // void onInit() {
//   //   super.onInit();
//   //
//   //
//   //   Future.delayed(const Duration(seconds: 2), () {
//   //     isShrunk.value = true;
//   //
//   //
//   //     Future.delayed(const Duration(milliseconds: 2000), () {
//   //       isMovedUp.value = true;
//   //
//   //
//   //       Future.delayed(const Duration(milliseconds: 80), () {
//   //         showFinalName.value = true;
//   //       });
//   //     });
//   //   });
//   //
//   //   // Your existing page update
//   //   Future.delayed(const Duration(seconds: 5), () {
//   //     page.value = 1;
//   //   });
//   // }
//
//   @override
//   void onInit() {
//     super.onInit();
//
//     // First animation (shrink + move up)
//     Future.delayed(const Duration(seconds: 2), () {
//       isShrunk.value = true;
//
//       Future.delayed(const Duration(milliseconds: 2000), () {
//         isMovedUp.value = true;
//
//         Future.delayed(const Duration(milliseconds: 80), () {
//           showFinalName.value = true; // show "Hey there!"
//         });
//       });
//     });
//
//     // After 5 seconds, switch to question
//     Future.delayed(const Duration(seconds: 5), () {
//       showFinalName.value = false; // hide "Hey there!"
//       page.value = 1;
//       Future.delayed(const Duration(milliseconds: 500), () {
//         showQuestion.value = true; // fade in "What should I call you?"
//       });
//     });
//   }
//
//
//
//
//   void onNameEntered(String name) {
//     enteredName.value = name.trim();
//   }
//
//   void onNameSubmitted() {
//     if (enteredName.value.isNotEmpty) {
//       page.value = 2; // Temporary page for animation
//
//       // Step 1: Move name upward
//       showFinalName.value = true;
//
//       // Step 2: After 1.5s fade out question
//       Future.delayed(const Duration(milliseconds: 1500), () {
//         showQuestion.value = false;
//       });
//
//       // Step 3: After question fades, show "Hey"
//       Future.delayed(const Duration(milliseconds: 2300), () {
//         showHey.value = true;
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



class OnboardingController extends GetxController {
  RxBool isShrunk = false.obs;
  RxInt page = 0.obs;

  final nameController = TextEditingController();
  RxString enteredName = ''.obs;
  RxBool showQuestion = false.obs;
  RxBool showNameOnTop = false.obs;
  RxBool showHey = false.obs;
  RxBool isMovedUp = false.obs;
  RxBool showLetsGetStarted = false.obs;
  RxBool moveLetsGetStartedUp = false.obs; // for upward animation
 
  RxBool showContinueWithPhone = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Phase 1: Logo animation
    Future.delayed(const Duration(seconds: 2), () {
      isShrunk.value = true;
      Future.delayed(const Duration(milliseconds: 2000), () {
        isMovedUp.value = true;
        Future.delayed(const Duration(milliseconds: 80), () {
          showHey.value = true;
        });
      });
    });

    // Phase 2: Asking name
    Future.delayed(const Duration(seconds: 5), () {
      showHey.value = false;
      page.value = 1;
      Future.delayed(const Duration(milliseconds: 300), () {
        showQuestion.value = true;
      });
    });
  }

  void onNameEntered(String name) {
    enteredName.value = name.trim();
  }

  // void onNameSubmitted() {
  //   if (enteredName.value.isNotEmpty) {
  //     showQuestion.value = false;
  //
  //     Future.delayed(const Duration(milliseconds: 100), () {
  //       showNameOnTop.value = true;
  //     });
  //
  //     Future.delayed(const Duration(milliseconds: 900), () {
  //       showHey.value = true;
  //     });
  //
  //     page.value = 2;
  //
  //     // After showing "Hey <name>" for 1.5 sec, show "Let's get started"
  //     Future.delayed(const Duration(seconds: 2), () {
  //       showHey.value = false;
  //       Future.delayed(const Duration(milliseconds: 300), () {
  //         showLetsGetStarted.value = true;
  //
  //         // After 5 seconds, move it up and show "Continue with email"
  //         Future.delayed(const Duration(seconds: 5), () {
  //           moveLetsGetStartedUp.value = true;
  //           Future.delayed(const Duration(milliseconds: 800), () {
  //             showLetsGetStarted.value = false;
  //             showContinueWithEmail.value = true;
  //           });
  //         });
  //       });
  //     });
  //   }
  // }

  // void onNameSubmitted() {
  //   if (enteredName.value.isEmpty) return;
  //
  //   // Step 1: Fade out question
  //   showQuestion.value = false;
  //
  //   // Step 2: Wait for fade-out, then switch to page 2
  //   Future.delayed(const Duration(milliseconds: 800), () {
  //     page.value = 2;
  //
  //     // Step 3: Animate name going up
  //     Future.delayed(const Duration(milliseconds: 100), () {
  //       showNameOnTop.value = true;
  //     });
  //
  //     // Step 4: Fade in "Hey"
  //     Future.delayed(const Duration(milliseconds: 900), () {
  //       showHey.value = true;
  //     });
  //
  //     // Step 5: After 2s, replace "Hey" with "Let's get started"
  //     Future.delayed(const Duration(seconds: 2), () {
  //       showHey.value = false;
  //
  //       Future.delayed(const Duration(milliseconds: 300), () {
  //         showLetsGetStarted.value = true;
  //
  //         // Step 6: After 5s, move up and show "Continue with email"
  //         Future.delayed(const Duration(seconds: 5), () {
  //           moveLetsGetStartedUp.value = true;
  //
  //           Future.delayed(const Duration(milliseconds: 800), () {
  //             showLetsGetStarted.value = false;
  //             showContinueWithEmail.value = true;
  //           });
  //         });
  //       });
  //     });
  //   });
  // }

  void onNameSubmitted() {
    if (enteredName.value.isEmpty) return;

    // Step 1: Fade out question
    showQuestion.value = false;

    Future.delayed(const Duration(milliseconds: 800), () {
      page.value = 2;

      // Step 2: Show name going up
      Future.delayed(const Duration(milliseconds: 100), () {
        showNameOnTop.value = true;
      });

      // Step 3: Show "Hey"
      Future.delayed(const Duration(milliseconds: 900), () {
        showHey.value = true;

        // Step 4: Wait 3 seconds, then fade out Hey + Name
        Future.delayed(const Duration(seconds: 3), () {
          showHey.value = false;
          showNameOnTop.value = false;

          // Step 5: Show "Let's get started"
          Future.delayed(const Duration(milliseconds: 800), () {
            page.value = 3;
            showLetsGetStarted.value = true;

            // Step 6: After 5s → move text up (container stays stable)
            Future.delayed(const Duration(seconds: 5), () {
              moveLetsGetStartedUp.value = true;

              // Step 7: After moving text up, wait 3s → show button at bottom
              // Future.delayed(const Duration(seconds: 3), () {
              //   showContinueWithEmail.value = true;
              // });
            });
          });
        });
      });
    });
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



