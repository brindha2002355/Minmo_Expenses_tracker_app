import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:minmo/view/spends_amount_view/subscriptions.dart';

import '../get_more_expenses/get_more_expenses.dart';





class MonthlyEmiPage extends StatefulWidget {
  const MonthlyEmiPage({super.key});

  @override
  State<MonthlyEmiPage> createState() => _MonthlyEmiPageState();
}

class _MonthlyEmiPageState extends State<MonthlyEmiPage>
    with TickerProviderStateMixin {
  bool firstConfirmed = false;
  bool secondVisible = false;
  bool secondConfirmed = false;
  bool showConfirmButton = false;
  late AnimationController tickController;
  late AnimationController textMoveController;
  late AnimationController buttonController;


  bool isChecked = false;
  bool showContinue = false;

  late AnimationController slideController;
  late Animation<Offset> slideAnimation;

  @override
  void initState() {
    super.initState();

    slideController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1), // start from bottom
      end: Offset(0, 0.2), // stop at center of first card
    ).animate(CurvedAnimation(
      parent: slideController,
      curve: Curves.easeOut,
    ));
    tickController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 400),
    );

    textMoveController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );

    buttonController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    slideController.dispose();
    super.dispose();
  }



  void onFirstConfirm() {
    setState(() => firstConfirmed = true);

    Future.delayed(const Duration(seconds: 2), () {
      setState(() => secondVisible = true);
      slideController.forward();
    });
  }

  void onSecondConfirm() {
    setState(() => secondConfirmed = true);

    // Let the tick flash for a short duration
    tickController.forward().then((_) {
      Future.delayed(const Duration(milliseconds: 600), () {
        setState(() {
          //  secondConfirmed = false; // hide tick + row
          showConfirmButton = true; // show continue button
        });
        buttonController.forward(); // animate button
      });
    });
  }


  void onCheckboxTapped() {
    setState(() {
      isChecked = true;
    });
    tickController.forward().then((_) {
      setState(() {
        showContinue = true;
      });
      textMoveController.forward();
      buttonController.forward();
    });
  }
  Widget buildContinueButton() {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, -1.5), // start above (same as text pos)
        end: const Offset(0, 2),      // settle at bottom
      ).animate(CurvedAnimation(
        parent: buttonController,
        curve: Curves.easeOutCubic,
      )),
      child: FadeTransition(
        opacity: buttonController,
        child: Align(
          alignment: Alignment.bottomCenter,
          child:     SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff25D0B8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical:15,horizontal:20),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 700),
                    pageBuilder: (context, animation, secondaryAnimation) => AddExpensesPage(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      // Phase 1: Dim background
                      final backgroundFade = Tween<double>(begin: 0.0, end: 1.0).animate(
                        CurvedAnimation(parent: animation, curve: const Interval(0.0, 0.3)),
                      );

                      // Phase 2: Credit card scale in
                      final scale = Tween<double>(begin: 0.8, end: 1.0).animate(
                        CurvedAnimation(parent: animation, curve: const Interval(0.3, 0.7, curve: Curves.easeOut)),
                      );

                      return Stack(
                        children: [
                          // Background dim + final page
                          FadeTransition(
                            opacity: backgroundFade,
                            child: child,
                          ),

                          // Credit card "preview" in center

                        ],
                      );
                    },
                  ),
                );


              },
              child: Text(
                "Confirm",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
  Widget buildBottomSection() {
    if (showConfirmButton) {
      // Continue Button with Slide/Fade animation
      return SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, -1.5), // start above (same as text pos)
          end: const Offset(0, 4),
        ).animate(CurvedAnimation(
          parent: buttonController,
          curve: Curves.easeOutBack,
        )),
        child: FadeTransition(
          opacity: buttonController,
          child:   SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff25D0B8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: EdgeInsets.symmetric(vertical:15,horizontal:20),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 700),
                    pageBuilder: (context, animation, secondaryAnimation) => SubscritpionPage(),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      // Phase 1: Dim background
                      final backgroundFade = Tween<double>(begin: 0.0, end: 1.0).animate(
                        CurvedAnimation(parent: animation, curve: const Interval(0.0, 0.3)),
                      );

                      // Phase 2: Credit card scale in
                      final scale = Tween<double>(begin: 0.8, end: 1.0).animate(
                        CurvedAnimation(parent: animation, curve: const Interval(0.3, 0.7, curve: Curves.easeOut)),
                      );

                      return Stack(
                        children: [
                          // Background dim + final page
                          FadeTransition(
                            opacity: backgroundFade,
                            child: child,
                          ),

                          // Credit card "preview" in center

                        ],
                      );
                    },
                  ),
                );


              },
              child: Text(
                "Confirm",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      // While not confirmed, show the confirm row
      return buildGlobalConfirmRow();
    }
  }
  Widget buildEmiCard({
    required String bankName,
    required String emiAmount,
    required String debitDate,
    required String dueDays,
    bool confirmed = false,
    int index = 0,
  }) {
    return Transform.translate(
      offset: Offset(0, index * -14.0), // stacked effect
      child: Stack(
        children: [
          // Main Card
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.only(bottom: 18), // space for bottom white box
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              gradient: confirmed
                  ? const LinearGradient(
                colors: [Color(0xff198B7B), Color(0xff2CB19E), Color(0xff198B7B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
                  : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xff000000),
                  Color(0xff2A2A2A),
                  Color(0xff000000),
                ],
                stops: [0.0, 0.5, 1.0],
              ),
              border: Border.all(
                color: Colors.white.withOpacity(0.15),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.08),
                  blurRadius: 12,
                  spreadRadius: 1,
                  offset: const Offset(0, 0),
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top: Bank Name + Edit icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          bankName,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "Give a Nickname",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.white54,
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.white38,
                            decorationThickness: 1,
                          ),
                        ),
                      ],
                    ),
                    const Icon(Icons.edit, color: Colors.white70, size: 18),
                  ],
                ),
                const SizedBox(height: 12),

                // Debit Info
                Text(
                  "Debited: $debitDate of every month",
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 18),

                // Monthly EMI
                Text(
                  "Monthly EMI",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  "₹ $emiAmount",
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30), // leave space for bottom box
              ],
            ),
          ),

          // Bottom Right White Container (Curved)
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 54, vertical: 20),
              decoration: const BoxDecoration(
                color:Color(0xffF4F5F6),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                //  bottomRight: Radius.circular(12),
                ),
              ),
              child: Text(
                "Due In $dueDays",
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



// Instead of per-card confirm row, add one global confirm row
  Widget buildGlobalConfirmRow() {
    return GestureDetector(
      onTap: () {
        if (!firstConfirmed) {
          onFirstConfirm();
        } else if (!secondConfirmed) {
          onSecondConfirm();
        }
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: (firstConfirmed && !secondVisible) || (secondConfirmed)
                  ? const Color(0xff198B7B)
                  : Colors.transparent,
              border: Border.all(color: const Color(0xff198B7B), width: 2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: (firstConfirmed && !secondVisible) || (secondConfirmed)
                ? const Icon(Icons.check, size: 18, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 10),
          Text(
            "Yep, this is correct",
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xff198B7B),
            ),
          ),
        ],
      ),
    );
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF4F5F6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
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
                    "Monthly EMI’s",
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff151617),
                    ),
                  ),
                ),

                const SizedBox(height: 20),


                // 🔹 Cards inside a stack (for animation)
                Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    buildEmiCard(
                      bankName: "Federal Bank",


                      dueDays: "6 Days",
                      confirmed: firstConfirmed, emiAmount: '', debitDate: '',
                    ),

                    // Second Card (slide animation)
                    if (secondVisible)
                      Positioned(
                        top:0, // relative to first card
                        left: 0,
                        right: 0,
                        child: SlideTransition(
                          position: slideAnimation,
                          child: buildEmiCard(
                            bankName: "ICICI Bank",


                            dueDays: "10 Days",
                            confirmed: secondConfirmed,  emiAmount: '', debitDate: '',
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 84),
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
                const SizedBox(height: 20),

                buildBottomSection(),


                const SizedBox(height: 40),
                //  if (showConfirmButton) buildContinueButton(),
              ],
            ),
          ),

          // Stack(
          //   alignment: Alignment.topCenter,
          //   children: [
          //     Column(
          //       children: [
          //         const SizedBox(height: 40),
          //
          //         // First Card
          //         buildCard(
          //           bankName: "Federal Bank",
          //           balance: "₹ 23,456",
          //           due: "₹ 8,784",
          //           dueDays: "6 Days",
          //           confirmed: firstConfirmed,
          //         ),
          //         const SizedBox(height: 24),
          //         buildGlobalConfirmRow(),
          //         const SizedBox(height: 40),
          //       ],
          //     ),
          //
          //     // Second Card inside First Card area
          //     if (secondVisible)
          //       Positioned(
          //         top: 100,
          //         left: 20,
          //         right: 20,
          //         child: SlideTransition(
          //           position: slideAnimation,
          //           child: Column(
          //             children: [
          //               buildCard(
          //                 bankName: "HDFC Bank",
          //                 balance: "₹ 12,300",
          //                 due: "₹ 3,200",
          //                 dueDays: "10 Days",
          //                 confirmed: secondConfirmed,
          //               ),
          //               const SizedBox(height: 44),
          //
          //               Row(
          //                   children: [
          //                     Checkbox( onChanged: (_) => onCheckboxTapped(), value: false,),
          //                     Text("Yep, this is correct"),
          //                   ]),
          //
          //
          //               // Continue button with Fade + Scale
          //               // if (showContinue)
          //               //   FadeTransition(
          //               //     opacity: buttonController,
          //               //     child: ScaleTransition(
          //               //       scale: buttonController,
          //               //       child: Align(
          //               //         alignment: Alignment.bottomCenter,
          //               //         child: ElevatedButton(onPressed: () {}, child: Text("Continue")),
          //               //       ),
          //               //     ),
          //               //   ),
          //             ],
          //           ),
          //         ),
          //       ),
          //
          //     // Confirm Button
          //     Positioned(
          //       bottom: 40,
          //       left: 0,
          //       right: 0,
          //       child: AnimatedOpacity(
          //         opacity: showConfirmButton ? 1 : 0,
          //         duration: const Duration(milliseconds: 600),
          //         child: showConfirmButton
          //             ? ElevatedButton(
          //           style: ElevatedButton.styleFrom(
          //             backgroundColor: const Color(0xff198B7B),
          //             shape: RoundedRectangleBorder(
          //               borderRadius: BorderRadius.circular(12),
          //             ),
          //             padding: const EdgeInsets.symmetric(
          //                 horizontal: 40, vertical: 14),
          //           ),
          //           onPressed: () {},
          //           child: Text(
          //             "Confirm",
          //             style: GoogleFonts.inter(
          //               fontSize: 16,
          //               fontWeight: FontWeight.w600,
          //               color: Colors.white,
          //             ),
          //           ),
          //         )
          //             : const SizedBox(),
          //       ),
          //     ),
          //   ],
          // ),
        ),
      ),
    );
  }
}

class CardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF1C1C1E), Color(0xFF000000)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();

    // Rounded rectangle with custom cut
    path.moveTo(0, 16);
    path.quadraticBezierTo(0, 0, 16, 0);
    path.lineTo(size.width - 16, 0);
    path.quadraticBezierTo(size.width, 0, size.width, 16);
    path.lineTo(size.width, size.height - 36);
    path.quadraticBezierTo(size.width - 36, size.height, size.width - 72, size.height);
    path.lineTo(16, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height - 16);
    path.close();

    canvas.drawPath(path, paint);

    // Text inside cut: "Due In 24 Days"
    final textPainter = TextPainter(
      text: TextSpan(
        text: "Due In 24 Days",
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.white,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(size.width - 150, size.height - 28));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
