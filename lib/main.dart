// import 'package:booknest_exam/view/splash_view.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: SplashView()
//     );
//   }
// }
import 'package:booknest_exam/view/home_view.dart';
import 'package:booknest_exam/view/login_view.dart';
import 'package:booknest_exam/view/register_view.dart';
import 'package:booknest_exam/view/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/splash',

      getPages: [
        GetPage(
          name: '/splash',
          page: () => const SplashView(),
        ),

        GetPage(
          name: '/login',
          page: () => LoginScreen(),
        ),
         GetPage(
          name: '/register',
          page: () => const RegisterView(),
        ),
           GetPage(
          name: '/home',
          page: () => const HomeView(),
        ),
      ],
    );
  }
}