import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:minmo/view/get_more_expenses/get_more_expenses.dart';
import 'package:minmo/view/login_flow/login_flow.dart';
import 'package:minmo/view/login_flow/sms_access_screen.dart';
import 'package:minmo/view/login_flow/text_vibrate.dart';
import 'package:minmo/view/onboarding/onboarding_page1.dart';
import 'package:minmo/view/sorting_messages_loading_page/sorting_messages.dart';
import 'package:minmo/view/spends_amount_view/bank_accounts.dart';
import 'package:minmo/view/spends_amount_view/creditcard.dart';
import 'package:minmo/view/spends_amount_view/monthly_emi.dart';
import 'package:minmo/view/spends_amount_view/subscriptions.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: [
      //  GetPage(name: '/', page: () =>(),)
        //GetPage(name: '/', page: () => CreditCardPage()),

       GetPage(name: '/', page: () => AddExpensesPage()),

      ],
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:vibration/vibration.dart';
//
//
// void main() {
//   runApp(const VibrationDemoApp());
// }
//
// class VibrationDemoApp extends StatelessWidget {
//   const VibrationDemoApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: VibrationFeedbackScreen(),
//     );
//   }
// }
//
// class VibrationFeedbackScreen extends StatefulWidget {
//   const VibrationFeedbackScreen({super.key});
//
//   @override
//   State<VibrationFeedbackScreen> createState() => _VibrationFeedbackScreenState();
// }
//
// class _VibrationFeedbackScreenState extends State<VibrationFeedbackScreen> {
//   bool canVibrate = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _checkVibrationSupport();
//   }
//
//   void _checkVibrationSupport() async {
//     final hasVibrator = await Vibration.hasVibrator();
//     if (hasVibrator != null && hasVibrator) {
//       setState(() {
//         canVibrate = true;
//       });
//     }
//   }
//
//   void _vibrate() async {
//     if (canVibrate) {
//       // Vibrate for 500 milliseconds
//       Vibration.vibrate(duration: 500);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.blueGrey[900],
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Padding(
//               padding: EdgeInsets.all(16.0),
//               child: Text(
//                 'Press the button to feel a vibration.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 18,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               onPressed: canVibrate ? _vibrate : null,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.teal,
//                 padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text(
//                 'Vibrate',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//             if (!canVibrate)
//               const Padding(
//                 padding: EdgeInsets.only(top: 20.0),
//                 child: Text(
//                   'Your device does not support vibration.',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: Colors.redAccent,
//                     fontSize: 16,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
