
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';

import 'continue_with_phone_screen.dart';
class LetsGetStartedScreen extends StatefulWidget {
  const LetsGetStartedScreen({super.key});

  @override
  State<LetsGetStartedScreen> createState() => _LetsGetStartedScreenState();
}

class _LetsGetStartedScreenState extends State<LetsGetStartedScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            SizedBox(height: height * 0.1),
            Text(
              "Let’s get started!",
              style: TextStyle(
                fontSize: width * 0.07,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: height * 0.15),
            Container(

              width: width * 0.25,
              height: width * 0.25,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF12C6AD), Color(0xFF29E5CC)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child:
                Image.asset("assets/Frame.png",  height: height * 0.12,
                  width: width * 0.18,),



              ),
            ),
            SizedBox(height: height * 0.30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF29E5CC),
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // ← radius here
                ),
              ),
              onPressed: () {
                Get.to(() =>PhoneLoginPage());
              },
              child:  Text("Continue with Phone",style: GoogleFonts.inter(  fontSize: width * 0.05,fontWeight: FontWeight.w600,color: Color(0xffFFFFFF)),),
            ),
            SizedBox(height:height*0.01),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF000000),
                minimumSize: Size(double.infinity, height * 0.07),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12), // ← radius here
                ),
              ),
              onPressed: () {},
              child:  Text("Continue with Email",style: GoogleFonts.inter(  fontSize: width * 0.05,fontWeight: FontWeight.w500,color: Color(0xffFFFFFF)),),
            ),

             SizedBox(height:height*0.01),




      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          SizedBox(
            width: (width - 60) / 2,
            child: ElevatedButton(
              onPressed: () {
                // TODO: Implement Apple Sign-In
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                minimumSize: const Size(156, 50), // Adjust size as needed
              ),
              child: Image.asset(
                "assets/appleicon.png",
                height: 24,
                width: 24,
              ),
            ),
          ),

          // Google Button
          SizedBox(
            width: (width - 60) / 2,
            child: ElevatedButton(
              onPressed: () {

              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                minimumSize: const Size(156, 50), // Adjust size as needed
              ),
              child: Image.asset(
                "assets/googleicon.png", // You can also use an SVG or other image
                height: 24,
                width: 24,
              ),
            ),
          ),
        ],
      )

      ],
        ),
      ),
    );
  }
}