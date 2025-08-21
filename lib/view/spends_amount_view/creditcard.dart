import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CreditCardPage extends StatelessWidget {
  const CreditCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),

              // Top Icon
              Center(
                child:   Hero(
                  tag: "msgBox",



                  child: Padding(
                    padding: EdgeInsets.all(10),
                    child: Image.asset("assets/animation/messaging.gif",height:66,width: 68,),
                  ),

                ),
              ),

              const SizedBox(height: 8),
              Text(
                "Sorting Messages",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey[600],
                ),
              ),

              const SizedBox(height: 28),

              // Title
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Credit Cards",
                  style: GoogleFonts.inter(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff151617),
                  ),
                ),
              ),

              const SizedBox(height: 40),


              Container(
                height: 200,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,   // diagonal start
                    end: Alignment.bottomRight, // diagonal end
                    colors: [
                      Color(0xff000000),   // dark
                      Color(0xff2A2A2A),   // lighter diagonal streak
                      Color(0xff000000),   // dark
                    ],
                    stops: [0.0, 0.5, 1.0],
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Bank Name + Balance
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                                color: Colors.white,
                              ),
                              child: const Icon(Icons.account_balance, color: Colors.blue),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Federal Bank",
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "₹ 23,456",
                          style: GoogleFonts.inter(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        Divider(thickness: 1,
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Due Amount + Days
                    Container(
                      width: 80,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Due",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 4),

                          Text(
                            "₹ 8,784",
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          Divider(thickness: 1,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "In 6 Days",
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Instruction Text
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: GoogleFonts.inter(
                    fontSize:14,
                    color: Colors.grey[600],
                  ),
                  children: const [
                    TextSpan(text: "Take a quick look and make sure the "),
                    TextSpan(
                        text: "balance",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(text: " and "),
                    TextSpan(
                        text: "accounts",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    TextSpan(text: " are correct before moving ahead."),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Edit Option
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              Image.asset("assets/images/edit_icon.png",height: 14,width: 14,),
                  const SizedBox(width: 6),
                  Text(
                    "Edit",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Checkbox + Text
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xff07B27C), width: 2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    "Yep, this is correct",
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff07B27C),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
