// import 'package:collector_app/views/login_page.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MySplash(),
//     );
//   }
// }

// class MySplash extends StatefulWidget {
//   const MySplash({super.key});

//   @override
//   _MySplashState createState() => _MySplashState();
// }

// class _MySplashState extends State<MySplash> {
//   @override
//   void initState() {
//     super.initState();
//     _navigateToMyScreen();
//   }

//   void _navigateToMyScreen() async {
//     await Future.delayed(const Duration(seconds: 3), () {});
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => const MyScreen()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Image.asset(
//         'assets/icons/Splash.png',
//         fit: BoxFit.cover, 
//         width: double.infinity,
//         height: double.infinity,
//       ),
//     );
//   }
// }
