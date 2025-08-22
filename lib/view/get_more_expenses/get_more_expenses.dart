import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddExpensesPage extends StatelessWidget {
  const AddExpensesPage({super.key});

  @override
  Widget build(BuildContext context) {
  //  final size = MediaQuery.of(context).size;
    final textScale = MediaQuery.of(context).textScaleFactor;
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;


    // Example scaling factor


    return Scaffold(
      backgroundColor: Color(0xffFF4F5F6),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) { return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.06,
                  vertical: screenHeight * 0.05,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
            
                    Padding(
                      padding: EdgeInsets.only(top: screenHeight * 0.009),
                      child: Column(
                        children: [
                          Text(
                            "Got more expenses\nwe didn’t mention?",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                                fontSize: 24 * textScale,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xff151617),
                                height: 1.1,        // 👈 reduces line spacing
                                letterSpacing: -0.3 // 👈 reduces space between letters
                            ),
                          ),
            
                          SizedBox(height: screenHeight * 0.01),
            
                          /// Illustration (replace with your asset or Lottie)
                          SizedBox(
            
                            child: Image.asset(
                              "assets/images/dollarsymbol.png",height: screenHeight * 0.2570,width: screenWidth*0.4961, // use your image here
                              fit: BoxFit.fill,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.01),
            
                          Text(
                            "Go ahead and add them too.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 20* textScale,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                              letterSpacing: -0.3,
                            ),
                          ),
                           SizedBox(height: screenHeight*0.02),
                          Text(
                            "The more you share, the better we’ve got your back!. Most miss a few expenses on the first try. Happens to the best of us.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontSize: 14 * textScale,
                              fontWeight: FontWeight.w200,
                              color: Color(0xff969696),
                              letterSpacing: -0.3,
                            ),
                          ),
                          SizedBox(height: screenHeight*0.02),
                          OutlinedButton.icon(
                            onPressed: () {
                              // your action here
                            },
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFFD0D0D0), // light grey bg (like your image)
                              side:BorderSide.none,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8), // rounded corners
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            ),
                            icon: const Icon(Icons.add, size: 20, color: Colors.teal),
                            label: Text(
                              "Add More",
                              style: GoogleFonts.inter(
                                fontSize: 16 * textScale,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff198B7B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
            
                    /// Buttons
                    Column(
                      children: [
            
            
            
            
            
            
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF21D4A7),
                              padding: EdgeInsets.symmetric(
                                vertical:screenHeight* 0.02,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              // Add Later action
                            },
                            child: Text(
                              "Add Later",
                              style: GoogleFonts.inter(
                                fontSize: 18 * textScale,
                                fontWeight: FontWeight.w600,
                                color: Color(0xffffffff),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ); },

        ),
      ),
    );
  }
}
