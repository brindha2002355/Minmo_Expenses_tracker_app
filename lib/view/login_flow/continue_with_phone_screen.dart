

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:minmo/view/login_flow/sms_access_screen.dart';

class PhoneLoginPage extends StatelessWidget {
  const PhoneLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 50),
                      Image.asset(
                        "assets/proicons_phone.png",
                        height: screenHeight * 0.045, // responsive image size
                        width: screenHeight * 0.045,
                      ),
                      const SizedBox(height: 50),
                      Text(
                        "Continue with Phone",
                        style: GoogleFonts.inter(
                          fontSize:screenWidth * 0.066,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff151617),
                        ),
                      ),
                      Text(
                        "Sign in or sign up with your phone number",
                        style: GoogleFonts.inter(
                          fontSize: screenWidth * 0.040,
                          fontWeight: FontWeight.w400,
                          color: const Color(0xff6E6F70),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        keyboardType: TextInputType.phone,
                        style: GoogleFonts.inter(
                          fontSize: screenWidth * 0.045,
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          hintText: "+91 81234 56789",
                          hintStyle:  GoogleFonts.inter(
                            color: Color(0xFF9E9E9E), // light gray for hint
                            fontSize: screenWidth * 0.050,
                          ),
                          filled: true,
                          fillColor: Color(0xFFF6F6F6), // soft background
                          contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const Spacer(),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF29E5CC),
                          minimumSize: const Size.fromHeight(50),
                        ),
                        onPressed: () {
                          Get.to(() =>SmsAccessScreen());
                        },
                        child:Text("Next",style: GoogleFonts.inter(fontSize: 20,fontWeight: FontWeight.w600,color: Color(0xffFFFFFF)),),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            );
          },

        ),
      ),
    );
  }
}
