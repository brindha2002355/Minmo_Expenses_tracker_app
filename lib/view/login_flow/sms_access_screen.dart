import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SmsAccessScreen extends StatelessWidget {
  const SmsAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;


    double scaleFont(double size) => size * screenWidth / 375;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: screenHeight),
            child: IntrinsicHeight(
              
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  SizedBox(height: screenHeight * 0.05),
                  Text(
                    "Quick Favor",
                    style: GoogleFonts.inter(fontSize: scaleFont(30), fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Image.asset("assets/Lock .png",height: screenHeight * 0.16,
                    width: screenWidth * 0.28,),
                  SizedBox(height: screenHeight * 0.06),
                  Text(
                    "SMS Access",
                    style: GoogleFonts.inter( fontSize: scaleFont(30), color: Color(0xFF25D0B8), fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: screenHeight * 0.025),

                  Text(
                    "To keep your finances on track, we just need access to your SMS for bank alerts.",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(fontSize: scaleFont(15), color: Color(0xFF969696), fontWeight: FontWeight.w300),
                  ),
                   SizedBox(height:screenHeight* 0.040),
          
                  Center(
                    child: SizedBox(
                      width: screenWidth * 0.8,
                      child: Column(
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/tick.png',
                                width: screenWidth * 0.05,
                              ),
                              SizedBox(width:screenWidth* 0.02),
                              Flexible(
                                child: Text(
                                  "Only related to transactions",
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: scaleFont(15),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                           SizedBox(height: screenHeight*0.012),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                'assets/tick.png',
                                width: screenWidth * 0.05,
                              ),
                               SizedBox(width:screenWidth* 0.02),
                              Flexible(
                                child: Text(
                                  "100% secure and private",
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: scaleFont(15),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.04),

                  Text(
                    "Your privacy is our priority",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: scaleFont(15),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                   SizedBox(height: screenHeight*0.006),
                  Text(
                    "Your data stays safe in your phone",
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: scaleFont(15),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
          
          



                  SizedBox(height: screenHeight * 0.090),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF25D0B8),
                      minimumSize: Size.fromHeight(50),
                    ),
                    onPressed: () {},
                    child:  Text("Allow Access", style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),),
                  ),
                   SizedBox(height:screenHeight* 0.02),
                  Text("Why minmo needs this", style: GoogleFonts.inter(
                    color: Color(0xff969696),
                    fontSize: scaleFont(15),
                    fontWeight: FontWeight.w200,
                  ),),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
