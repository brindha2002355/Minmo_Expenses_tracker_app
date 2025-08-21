import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddExpensesPage extends StatelessWidget {
  const AddExpensesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Scaffold(
      backgroundColor: Color(0xffF4F5F6),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
            vertical: size.height * 0.05,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Padding(
                padding: EdgeInsets.only(top: size.height * 0.009),
                child: Column(
                  children: [
                    Text(
                      "Got more expenses\nwe didn’t mention?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xff151617),
                          height: 1.1,        // 👈 reduces line spacing
                          letterSpacing: -0.3 // 👈 reduces space between letters
                      ),
                    ),

                    SizedBox(height: size.height * 0.05),

                    /// Illustration (replace with your asset or Lottie)
                    SizedBox(
                      height: size.height * 0.2,
                      child: Image.asset(
                        "assets/images/dollarsymbol.png", // use your image here
                        fit: BoxFit.contain,
                      ),
                    ),
                    SizedBox(height: size.height * 0.05),

                    Text(
                      "Go ahead and add them too.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                          letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "The more you share, the better we’ve got your back!\n"
                          "Most miss a few expenses on the first try.\n"
                          "Happens to the best of us.",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff969696),
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),

              /// Buttons
              Column(
                children: [

                  OutlinedButton.icon(
                  onPressed: () {
        // your action here
      },
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.teal, width: 1.5), // border
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // corner radius
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10), // spacing
        ),
        icon: const Icon(Icons.add, size: 20, color: Colors.teal),
        label: Text(
          "Add More",
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.teal,
          ),
        ),
      ),


        const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF21D4A7),
                        padding: EdgeInsets.symmetric(
                          vertical: size.height * 0.02,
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
                          fontSize: size.width * 0.045,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
    );
  }
}
