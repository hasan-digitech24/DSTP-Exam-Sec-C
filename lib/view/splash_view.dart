// import 'package:booknest_exam/utils/app_assets.dart';
// import 'package:flutter/material.dart';

// class SplashView extends StatefulWidget {
//   const SplashView({super.key});

//   @override
//   State<SplashView> createState() => _SplashViewState();
// }

// class _SplashViewState extends State<SplashView> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Image.asset(AppAssets.logo, width: 96, height: 96),
//             SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text("Book", style: TextStyle(fontSize: 30, fontWeight: .bold)),
//                 Text(
//                   "Nest",
//                   style: TextStyle(
//                     fontSize: 30,
//                     fontWeight: .bold,
//                     color: Color(0xff6554C0),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),

//             Text(
//               "Discover Your Next Read",
//               style: TextStyle(
//                 fontSize: 15,
//                 fontWeight: .w400,
//                 color: Color(0xff78788C),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:booknest_exam/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Get.offNamed('/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppAssets.logo,
              width: 96,
              height: 96,
            ),

            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Book",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "Nest",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff6554C0),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            const Text(
              "Discover Your Next Read",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Color(0xff78788C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}