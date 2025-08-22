// class CreditCardPage extends StatefulWidget {
//   const CreditCardPage({super.key});
//
//   @override
//   State<CreditCardPage> createState() => _CreditCardPageState();
// }
//
// class _CreditCardPageState extends State<CreditCardPage>
//     with TickerProviderStateMixin {
//   bool firstConfirmed = false;
//   bool secondVisible = false;
//   bool secondConfirmed = false;
//   bool showConfirmButton = false;
//   late AnimationController tickController;
//   late AnimationController textMoveController;
//   late AnimationController buttonController;
//
//   bool isChecked = false;
//   bool showContinue = false;
//
//   late AnimationController slideController;
//   late Animation<Offset> slideAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//
//     slideController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );
//
//     slideAnimation = Tween<Offset>(
//       begin: const Offset(0, 0.4), // start from bottom
//       end: Offset(0, 0), // stop at center of first card
//     ).animate(CurvedAnimation(
//       parent: slideController,
//       curve: Curves.easeOut,
//     ));
//     tickController = AnimationController(
//       vsync: this,
//       duration: Duration(milliseconds: 400),
//     );
//
//     textMoveController = AnimationController(
//       vsync: this,
//       duration: Duration(milliseconds: 500),
//     );
//
//     buttonController = AnimationController(
//       vsync: this,
//       duration: Duration(milliseconds: 500),
//     );
//   }
//
//   @override
//   void dispose() {
//     slideController.dispose();
//     super.dispose();
//   }
//
//   void onFirstConfirm() {
//     setState(() => firstConfirmed = true);
//
//     Future.delayed(const Duration(seconds: 2), () {
//       setState(() => secondVisible = true);
//       slideController.forward();
//     });
//   }
//
//   void onSecondConfirm() {
//     setState(() => secondConfirmed = true);
//
//     Future.delayed(const Duration(milliseconds: 800), () {
//       setState(() => showConfirmButton = true);
//     });
//   }
//   void onCheckboxTapped() {
//     setState(() {
//       isChecked = true;
//     });
//     tickController.forward().then((_) {
//       setState(() {
//         showContinue = true;
//       });
//       textMoveController.forward();
//       buttonController.forward();
//     });
//   }
//
//   Widget buildCard({
//     required String bankName,
//     required String balance,
//     required String due,
//     required String dueDays,
//     required bool confirmed,
//   }) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 500),
//       height: 200,
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(16),
//         gradient: confirmed
//             ? const LinearGradient(
//           colors: [Color(0xff0F9D58), Color(0xff34A853)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         )
//             : const LinearGradient(
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//           colors: [
//             Color(0xff000000),
//             Color(0xff2A2A2A),
//             Color(0xff000000),
//           ],
//           stops: [0.0, 0.5, 1.0],
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.15),
//             blurRadius: 10,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // Bank Name + Balance
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 bankName,
//                 style: GoogleFonts.inter(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.white,
//                 ),
//               ),
//               Text(
//                 balance,
//                 style: GoogleFonts.inter(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w500,
//                   color: Colors.white,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           // Due Info
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("Due",
//                   style: GoogleFonts.inter(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.white70)),
//               const SizedBox(height: 4),
//               Text(due,
//                   style: GoogleFonts.inter(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white)),
//               const Divider(thickness: 1, height: 1),
//               const SizedBox(height: 8),
//               Text("In $dueDays",
//                   style: GoogleFonts.inter(
//                       fontSize: 13,
//                       fontWeight: FontWeight.w400,
//                       color: Colors.white70)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget buildConfirmRow(bool confirmed, VoidCallback onConfirm) {
//     return GestureDetector(
//       onTap: confirmed ? null : onConfirm,
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           AnimatedContainer(
//             duration: const Duration(milliseconds: 400),
//             width: 28,
//             height: 28,
//             decoration: BoxDecoration(
//               color: confirmed ? const Color(0xff198B7B) : Colors.transparent,
//               border: Border.all(color: const Color(0xff198B7B), width: 2),
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: confirmed
//                 ? AnimatedScale(
//               scale: confirmed ? 1.2 : 1.0,
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.elasticOut,
//               child: const Icon(Icons.check, size: 18, color: Colors.white),
//             )
//                 : null,
//           ),
//           const SizedBox(width: 10),
//           Text(
//             "Yep, this is correct",
//             style: GoogleFonts.inter(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//               color: const Color(0xff198B7B),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF9F9F9),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: Stack(
//             alignment: Alignment.topCenter,
//             children: [
//               Column(
//                 children: [
//                   const SizedBox(height: 40),
//
//                   // First Card
//                   buildCard(
//                     bankName: "Federal Bank",
//                     balance: "₹ 23,456",
//                     due: "₹ 8,784",
//                     dueDays: "6 Days",
//                     confirmed: firstConfirmed,
//                   ),
//                   const SizedBox(height: 24),
//                   buildConfirmRow(firstConfirmed, onFirstConfirm),
//                   const SizedBox(height: 40),
//                 ],
//               ),
//
//               // Second Card inside First Card area
//               if (secondVisible)
//                 Positioned(
//                   top: 100,
//                   left: 20,
//                   right: 20,
//                   child: SlideTransition(
//                     position: slideAnimation,
//                     child: Column(
//                       children: [
//                         buildCard(
//                           bankName: "HDFC Bank",
//                           balance: "₹ 12,300",
//                           due: "₹ 3,200",
//                           dueDays: "10 Days",
//                           confirmed: secondConfirmed,
//                         ),
//                         const SizedBox(height: 44),
//
//                         Row(
//                             children: [
//                               Checkbox( onChanged: (_) => onCheckboxTapped(), value: false,),
//                               Text("Yep, this is correct"),
//                             ]),
//
//
//                         // Continue button with Fade + Scale
//                         // if (showContinue)
//                         //   FadeTransition(
//                         //     opacity: buttonController,
//                         //     child: ScaleTransition(
//                         //       scale: buttonController,
//                         //       child: Align(
//                         //         alignment: Alignment.bottomCenter,
//                         //         child: ElevatedButton(onPressed: () {}, child: Text("Continue")),
//                         //       ),
//                         //     ),
//                         //   ),
//                       ],
//                     ),
//                   ),
//                 ),
//
//               // Confirm Button
//               Positioned(
//                 bottom: 40,
//                 left: 0,
//                 right: 0,
//                 child: AnimatedOpacity(
//                   opacity: showConfirmButton ? 1 : 0,
//                   duration: const Duration(milliseconds: 600),
//                   child: showConfirmButton
//                       ? ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xff198B7B),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 40, vertical: 14),
//                     ),
//                     onPressed: () {},
//                     child: Text(
//                       "Confirm",
//                       style: GoogleFonts.inter(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                       ),
//                     ),
//                   )
//                       : const SizedBox(),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//
// class CreditCardPage extends StatefulWidget {
//   const CreditCardPage({super.key});
//
//   @override
//   State<CreditCardPage> createState() => _CreditCardPageState();
// }
//
// class _CreditCardPageState extends State<CreditCardPage> with TickerProviderStateMixin{
//   bool firstConfirmed = false;
//   bool secondVisible = false;
//   bool secondConfirmed = false;
//   bool showConfirmButton = false;
//
//   late AnimationController slideController;
//   late Animation<Offset> slideAnimation;
//   @override
//   void initState() {
//     super.initState();
//
//     slideController = AnimationController(
//       vsync: this,
//       duration: Duration(milliseconds: 600),
//     );
//
//     slideAnimation = Tween<Offset>(
//       begin: Offset(0, 1), // 🔥 start from bottom
//       end: Offset(0, 0),
//     ).animate(CurvedAnimation(
//       parent: slideController,
//       curve: Curves.easeOut,
//     ));
//   }
//
//   @override
//   void dispose() {
//     slideController.dispose();
//     super.dispose();
//   }
//
//   void onFirstConfirm() {
//     setState(() => firstConfirmed = true);
//
//     Future.delayed(Duration(seconds: 2), () {
//       setState(() => secondVisible = true);
//       slideController.forward();
//     });
//   }
//
//   void onSecondConfirm() {
//     setState(() => secondConfirmed = true);
//
//     Future.delayed(Duration(milliseconds: 800), () {
//       setState(() => showConfirmButton = true);
//     });
//   }
//
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xffF9F9F9),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const SizedBox(height: 24),
//
//               // Top Icon
//               Center(
//                 child:   Hero(
//                   tag: "msgBox",
//
//
//
//                   child: Padding(
//                     padding: EdgeInsets.all(10),
//                     child: Image.asset("assets/animation/messaging.gif",height:66,width: 68,),
//                   ),
//
//                 ),
//               ),
//
//               const SizedBox(height: 8),
//               Text(
//                 "Sorting Messages",
//                 style: GoogleFonts.inter(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w400,
//                   color: Colors.grey[600],
//                 ),
//               ),
//
//               const SizedBox(height: 28),
//
//               // Title
//               Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   "Credit Cards",
//                   style: GoogleFonts.inter(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xff151617),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 40),
//
//
//               Container(
//                 height: 200,
//                 width: double.infinity,
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(16),
//                   gradient: const LinearGradient(
//                     begin: Alignment.topLeft,   // diagonal start
//                     end: Alignment.bottomRight, // diagonal end
//                     colors: [
//                       Color(0xff000000),   // dark
//                       Color(0xff2A2A2A),   // lighter diagonal streak
//                       Color(0xff000000),   // dark
//                     ],
//                     stops: [0.0, 0.5, 1.0],
//                   ),
//
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       blurRadius: 10,
//                       offset: const Offset(0, 6),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Bank Name + Balance
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           children: [
//                             ClipRRect(
//                               borderRadius: BorderRadius.circular(6),
//                               child: Image.asset(
//                                 "assets/images/federalbank.png",
//                                 height: 37,
//                                 width: 37,
//                                 fit: BoxFit.contain,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Text(
//                               "Federal Bank",
//                               style: GoogleFonts.inter(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w500,
//                                 color: Color(0xffffffff),
//                               ),
//                             ),
//                           ],
//                         ),
//                         Container(
//                           width: 80, // adjust width of divider
//                           child: Column(
//                             children: [
//                               Text(
//                                 "₹ 23,456",
//                                 style: GoogleFonts.inter(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.white,
//                                 ),
//                               ),
//
//                               Divider(
//                                 color: Colors.white70,
//                                 thickness: 1,  height: 1,
//                               ),
//                             ],
//                           ),
//                         ),
//
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//
//                     // Due Amount + Days
//                     Container(
//                       width: 80,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             "Due",
//                             style: GoogleFonts.inter(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.white70,
//                             ),
//                           ),
//                           const SizedBox(height: 4),
//
//                           Text(
//                             "₹ 8,784",
//                             style: GoogleFonts.inter(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white,
//                             ),
//                           ),
//                           Divider(thickness: 1,height:1
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             "In 6 Days",
//                             style: GoogleFonts.inter(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w400,
//                               color: Colors.white70,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 28),
//
//               // Instruction Text
//               RichText(
//                 textAlign: TextAlign.center,
//                 text: TextSpan(
//                   style: GoogleFonts.inter(
//                     fontSize:14,
//                     color: Colors.grey[600],
//                   ),
//                   children: const [
//                     TextSpan(text: "Take a quick look and make sure the "),
//                     TextSpan(
//                         text: "balance",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//                     TextSpan(text: " and "),
//                     TextSpan(
//                         text: "accounts",
//                         style: TextStyle(fontWeight: FontWeight.bold)),
//                     TextSpan(text: " are correct before moving ahead."),
//                   ],
//                 ),
//               ),
//
//               const SizedBox(height: 20),
//
//               // Edit Option
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//               Image.asset("assets/images/edit_icon.png",height: 14,width: 14,),
//                   const SizedBox(width: 6),
//                   Text(
//                     "Edit",
//                     style: GoogleFonts.inter(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w500,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 24),
//
//               // Checkbox + Text
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 24,
//                     height: 24,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: const Color(0xff198B7B), width: 2),
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                   ),
//                   const SizedBox(width: 10),
//                   Text(
//                     "Yep, this is correct",
//                     style: GoogleFonts.inter(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                       color: const Color(0xff198B7B),
//                     ),
//                   ),
//                 ],
//               ),
//
//               const SizedBox(height: 40),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class CreditCardPage extends StatefulWidget {
  const CreditCardPage({super.key});

  @override
  State<CreditCardPage> createState() => _CreditCardPageState();
}

class _CreditCardPageState extends State<CreditCardPage>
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
      begin: const Offset(0, 0.4), // start from bottom
      end: Offset(0, 0), // stop at center of first card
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

    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() => showConfirmButton = true);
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

  Widget buildCard({
    required String bankName,
    required String balance,
    required String due,
    required String dueDays,
    required bool confirmed,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      height: 200,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: confirmed
            ? const LinearGradient(
          colors: [Color(0xff0F9D58), Color(0xff34A853)],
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
              Text(
                bankName,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Text(
                balance,
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Due Info
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Due",
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white70)),
              const SizedBox(height: 4),
              Text(due,
                  style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white)),
              const Divider(thickness: 1, height: 1),
              const SizedBox(height: 8),
              Text("In $dueDays",
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Colors.white70)),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildConfirmRow(bool confirmed, VoidCallback onConfirm) {
    return GestureDetector(
      onTap: confirmed ? null : onConfirm,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: confirmed ? const Color(0xff198B7B) : Colors.transparent,
              border: Border.all(color: const Color(0xff198B7B), width: 2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: confirmed
                ? AnimatedScale(
              scale: confirmed ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.elasticOut,
              child: const Icon(Icons.check, size: 18, color: Colors.white),
            )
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
      backgroundColor: const Color(0xffF9F9F9),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Column(
                children: [
                  const SizedBox(height: 40),

                  // First Card
                  buildCard(
                    bankName: "Federal Bank",
                    balance: "₹ 23,456",
                    due: "₹ 8,784",
                    dueDays: "6 Days",
                    confirmed: firstConfirmed,
                  ),
                  const SizedBox(height: 24),
                  buildConfirmRow(firstConfirmed, onFirstConfirm),
                  const SizedBox(height: 40),
                ],
              ),

              // Second Card inside First Card area
              if (secondVisible)
                Positioned(
                  top: 100,
                  left: 20,
                  right: 20,
                  child: SlideTransition(
                    position: slideAnimation,
                    child: Column(
                      children: [
                        buildCard(
                          bankName: "HDFC Bank",
                          balance: "₹ 12,300",
                          due: "₹ 3,200",
                          dueDays: "10 Days",
                          confirmed: secondConfirmed,
                        ),
                        const SizedBox(height: 44),

                        Row(
                            children: [
                              Checkbox( onChanged: (_) => onCheckboxTapped(), value: false,),
                              Text("Yep, this is correct"),
                            ]),


                        // Continue button with Fade + Scale
                        // if (showContinue)
                        //   FadeTransition(
                        //     opacity: buttonController,
                        //     child: ScaleTransition(
                        //       scale: buttonController,
                        //       child: Align(
                        //         alignment: Alignment.bottomCenter,
                        //         child: ElevatedButton(onPressed: () {}, child: Text("Continue")),
                        //       ),
                        //     ),
                        //   ),
                      ],
                    ),
                  ),
                ),

              // Confirm Button
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: AnimatedOpacity(
                  opacity: showConfirmButton ? 1 : 0,
                  duration: const Duration(milliseconds: 600),
                  child: showConfirmButton
                      ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff198B7B),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 14),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Confirm",
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  )
                      : const SizedBox(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



