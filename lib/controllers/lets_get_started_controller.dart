import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LetsGetStartedController extends GetxController {
  var textMovedUp = false.obs;
  var showButton = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Step 1: Wait 5 seconds, then move text up
    Future.delayed(Duration(seconds: 5), () {
      textMovedUp.value = true;

      // Step 2: Wait 3 more seconds, then show button
      Future.delayed(Duration(seconds: 3), () {
        showButton.value = true;
      });
    });
  }
}


