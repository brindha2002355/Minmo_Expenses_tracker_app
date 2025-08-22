import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:minmo/view/spends_amount_view/subscriptions.dart';

import 'creditcard.dart';

// class BankAccountsPage extends StatefulWidget {
//   const BankAccountsPage({super.key});
//
//   @override
//   State<BankAccountsPage> createState() => _BankAccountsPageState();
// }
//
// class _BankAccountsPageState extends State<BankAccountsPage> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final textScale = MediaQuery.of(context).textScaleFactor;
//
//     // Example scaling factor
//     double scale(double value) => value * screenWidth / 375;
//
//
//     return Scaffold(
//       backgroundColor: Color(0xffF4F5F6),
//       body: SafeArea(
//         child: Column(
//           children: [
//
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 20),
//               child: Column(
//                 children: [
//                   Center(
//                     child:   Hero(
//                       tag: "msgBox",
//
//
//
//                       child: Padding(
//                         padding: EdgeInsets.all(10),
//                         child: Image.asset("assets/animation/messaging.gif",height:66,width: 68,),
//                       ),
//
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     "Sorting Messages",
//                     style: GoogleFonts.poppins(
//                       fontSize: 14,
//                       color:Color(0xffACACAC),
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(height: 28,),
//
//             // inside your Column
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "Bank Accounts",
//                         style: GoogleFonts.inter(
//                           fontSize: 24,
//                           color: Color(0xff151617),
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                       Image.asset('assets/images/menu_sort.png',height: 20,width: 20,)
//                     ],
//                   ),
//                   SizedBox(height: 28,),
//                   _bankTile("Federal Bank", "₹ 31,234", "assets/images/federalbank.png"),
//                   const SizedBox(height: 12),
//                   _bankTile("ICICI Bank", "₹ 56,830", "assets/images/icici.png"),
//                   const SizedBox(height: 12),
//                   _bankTile("IDBI Bank", "₹ 72,583", "assets/images/idbi.png"),
//                 ],
//               ),
//             ),
//
// // ✅ Put Total outside the padded Column
//             Divider(color: Colors.grey.shade300, height: 1),
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
//               color: Colors.white,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("Total", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500, color: const Color(0xffB0B0B0))),
//                   Text("₹ 1,60,647", style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w600, color: const Color(0xff151617))),
//                 ],
//               ),
//             ),
//
// SizedBox(height: 20,),
//
//             // Add Account
//             Center(
//               child: TextButton(
//                 onPressed: () {},
//                 child: Text(
//                   "+ Add Account",
//                   style: GoogleFonts.inter(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                     color: Color(0xff198B7B),
//                   ),
//                 ),
//               ),
//             ),
//
// Spacer(),
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 children: [
//                   RichText(
//                     textAlign: TextAlign.center,
//                     text: TextSpan(
//                       style: GoogleFonts.poppins(
//                         fontSize: 14,
//                         color: Colors.grey[600],
//                       ),
//                       children: [
//                         const TextSpan(text: "Take a quick look and make sure the "),
//                         TextSpan(
//                           text: "balance",
//                           style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
//                         ),
//                         const TextSpan(text: " and "),
//                         TextSpan(
//                           text: "accounts",
//                           style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
//                         ),
//                         const TextSpan(text: " are correct before moving ahead."),
//                       ],
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Color( 0xff25D0B8),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                       ),
//                       onPressed: () {
//                         Get.to(CreditCardPage());
//                       },
//                       child: Text(
//                         "Confirm",
//                         style: GoogleFonts.poppins(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w600,
//                           color: Color(0xffffffff),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             )
//
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _bankTile(String name, String balance, String iconUrl) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             // ✅ Square logo with rounded corners
//             ClipRRect(
//               borderRadius: BorderRadius.circular(6),
//               child: Image.asset(
//                 iconUrl,
//                 height: 37,
//                 width: 37,
//                 fit: BoxFit.contain,
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 name,
//                 style: GoogleFonts.inter(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w500,
//                   color: const Color(0xff000000),
//                 ),
//               ),
//             ),
//             Text(
//               balance,
//               style: GoogleFonts.inter(
//                 fontSize: 20,
//                 fontWeight: FontWeight.w400,
//                 color: const Color(0xff000000),
//               ),
//             ),
//             const SizedBox(width: 8),
//             Image.asset(
//               "assets/images/edit_icon.png",
//               height: 16,
//               width: 16,
//             ),
//           ],
//         ),
//
//         // ✅ Divider after each row
//         const SizedBox(height: 12),
//         Divider(
//           color: Colors.grey.shade300,
//           thickness: 1,
//           height: 1,
//         ),
//        // const SizedBox(height: 12),
//       ],
//     );
//   }
//
//
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'creditcard.dart';

class BankAccountsPage extends StatefulWidget {
  const BankAccountsPage({super.key});

  @override
  State<BankAccountsPage> createState() => _BankAccountsPageState();
}

class _BankAccountsPageState extends State<BankAccountsPage> with  SingleTickerProviderStateMixin  {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _scaleAnimation = Tween<double>(begin: 1.5, end: 0.01).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onConfirm() async {
    // Start animation
    await _controller.forward();
    await _controller.reverse();

    // Small delay (optional, looks smooth)
    await Future.delayed(const Duration(milliseconds: 150));

    // Navigate after animation completes
    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>  CreditCardPage()),
      );
    }
  }


  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final textScale = MediaQuery.of(context).textScaleFactor;

    // Example scaling factor
    double scale(double value) => value * screenWidth / 360;
    // 375 is base width for iPhone X

    return
      Scaffold(
        backgroundColor: Color(0xffF4F5F6),
        body: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height:36),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: scale(20)),
                        child: Column(
                          children: [
                            SizedBox(height:36),
                            Center(
                              child: Column(
                                children: [
                                  Hero(
                                    tag: "msgBox",
                                    child: Image.asset(
                                      "assets/animation/messaging.gif",
                                      height: scale(66),
                                      width: scale(68),
                                    ),
                                  ),
                                  SizedBox(height: scale(8)),
                                  Text(
                                    "Sorting Messages",
                                    style: GoogleFonts.poppins(
                                      fontSize: scale(14),
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xffACACAC),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: scale(28)),
              
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Bank Accounts",
                                  style: GoogleFonts.inter(
                                    fontSize: scale(24),
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xff151617),
                                  ),
                                ),
                                Image.asset(
                                  'assets/images/menu_sort.png',
                                  height: scale(20),
                                  width: scale(20),
                                ),
                              ],
                            ),
                            SizedBox(height: scale(28)),
                            _bankTile("Federal Bank", "₹ 31,234", "assets/images/federalbank.png", scale),
                            SizedBox(height: scale(12)),
                            _bankTile("ICICI Bank", "₹ 56,830", "assets/images/icici.png", scale),
                            SizedBox(height: scale(12)),
                            _bankTile("IDBI Bank", "₹ 72,583", "assets/images/idbi.png", scale),
                          ],
                        ),
                      ),
              
              
                      _totalSection(scale),
              
                      // 👇 This pushes footer to bottom if content is short
                      Spacer(),
              
                      // ----- Footer -----
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: scale(20), vertical: scale(20)),
                        child: Column(
                          children: [
                            _addAccountButton(scale),
                            SizedBox(height: scale(20)),
                            _footer(scale),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );


    //   Scaffold(
    //   backgroundColor: const Color(0xffF4F5F6),
    //   body: SafeArea(
    //     child: SingleChildScrollView(
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           // Header
    //           Padding(
    //             padding: EdgeInsets.symmetric(horizontal: scale(20), ),
    //             child: Column(
    //               children: [
    //                 Center(
    //                   child: Column(
    //                     children: [
    //                       Hero(
    //                         tag: "msgBox",
    //                         child: Image.asset(
    //                           "assets/animation/messaging.gif",
    //                           height: scale(66),
    //                           width: scale(68),
    //                         ),
    //                       ),
    //                       SizedBox(height: scale(8)),
    //                       Text(
    //                         "Sorting Messages",
    //                         style: GoogleFonts.poppins(
    //                           fontSize: scale(14),
    //                           fontWeight: FontWeight.w500,
    //                           color: const Color(0xffACACAC),
    //                         ),
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //                 SizedBox(height: scale(28)),
    //
    //                 // Bank Accounts Title
    //                 Row(
    //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                   children: [
    //                     Text(
    //                       "Bank Accounts",
    //                       style: GoogleFonts.inter(
    //                         fontSize: scale(24),
    //                         fontWeight: FontWeight.w600,
    //                         color: const Color(0xff151617),
    //                       ),
    //                     ),
    //                     Image.asset(
    //                       'assets/images/menu_sort.png',
    //                       height: scale(20),
    //                       width: scale(20),
    //                     ),
    //                   ],
    //                 ),
    //                 SizedBox(height: scale(28)),
    //
    //                 // Bank Tiles
    //                 _bankTile("Federal Bank", "₹ 31,234", "assets/images/federalbank.png", scale),
    //                 SizedBox(height: scale(12)),
    //                 _bankTile("ICICI Bank", "₹ 56,830", "assets/images/icici.png", scale),
    //                 SizedBox(height: scale(12)),
    //                 _bankTile("IDBI Bank", "₹ 72,583", "assets/images/idbi.png", scale),
    //               ],
    //             ),
    //           ),
    //
    //
    //
    //               _totalSection(scale),
    //           Spacer(),
    //
    //
    //           SizedBox(height: scale(20)),
    //           Padding(
    //             padding: EdgeInsets.symmetric(horizontal: scale(20), vertical: scale(20)),
    //             child: Column(
    //               children: [
    //                 _addAccountButton(scale),
    //                 SizedBox(height: scale(20)),
    //
    //                 _footer(scale),
    //               ],
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
  }
  Widget _totalSection(double Function(double) scale) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric( vertical:scale(10)),
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: scale(20), ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Total",
              style: GoogleFonts.inter(
                fontSize: scale(18),
                fontWeight: FontWeight.w500,
                color: const Color(0xffB0B0B0),
              ),
            ),
            Text(
              "₹ 1,60,647",
              style: GoogleFonts.inter(
                fontSize: scale(24),
                fontWeight: FontWeight.w600,
                color: const Color(0xff151617),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _addAccountButton(double Function(double) scale) {
    return Center(
      child: TextButton(
        onPressed: () {},
        child: Text(
          "+ Add Account",
          style: GoogleFonts.inter(
            fontSize: scale(16),
            fontWeight: FontWeight.w500,
            color: const Color(0xff198B7B),
          ),
        ),
      ),
    );
  }

  Widget _footer(double Function(double) scale) {
    return Padding(
      padding: EdgeInsets.only(
        left: scale(0),
        right: scale(0),
        bottom: scale(20), // Safe bottom padding
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // 👈 important for footer behavior
        children: [
          // Info text
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.inter(
                fontSize: scale(14),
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

          SizedBox(height: scale(15)),

          // Confirm button


          SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff25D0B8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(scale(12)),
                  ),
                  padding: EdgeInsets.symmetric(vertical: scale(15),horizontal: scale(20)),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    PageRouteBuilder(
                      transitionDuration: const Duration(milliseconds: 700),
                      pageBuilder: (context, animation, secondaryAnimation) => CreditCardPage(),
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
                    fontSize: scale(18),
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

        ],
      ),
    );
  }


  Widget _bankTile(String name, String balance, String iconUrl, double Function(double) scale) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(scale(6)),
              child: Image.asset(
                iconUrl,
                height: scale(37),
                width: scale(37),
                fit: BoxFit.contain,
              ),
            ),
            SizedBox(width: scale(12)),
            Expanded(
              child: Text(
                name,
                style: GoogleFonts.inter(
                  fontSize: scale(18),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Text(
              balance,
              style: GoogleFonts.inter(
                fontSize: scale(20),
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(width: scale(8)),
            Image.asset(
              "assets/images/edit_icon.png",
              height: scale(16),
              width: scale(16),
            ),
          ],
        ),
        SizedBox(height: scale(12)),
        Divider(color: Colors.grey.shade300, thickness: 1, height: 1),
      ],
    );
  }

}

