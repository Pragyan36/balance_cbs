import 'package:collector_app/common/app/navigation_service.dart';
import 'package:collector_app/common/wrapper/multi_bloc_wrapper.dart';
import 'package:collector_app/common/wrapper/multi_repo_wrapper.dart';
import 'package:collector_app/feature/auth/ui/screens/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryWrapper(
      env: "https://internal.balancecbs.com/api/collector",
      child: MultiBlocWrapper(
        env: "https://internal.balancecbs.com/api/collector",
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: NavigationService.navigationKey,
          home: const MySplash(),
        ),
      ),
    );
  }
}

class MySplash extends StatefulWidget {
  const MySplash({super.key});

  @override
  _MySplashState createState() => _MySplashState();
}

class _MySplashState extends State<MySplash> {
  @override
  void initState() {
    super.initState();
    _navigateToMyScreen();
  }

  void _navigateToMyScreen() async {
    await Future.delayed(const Duration(seconds: 3), () {});
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Image.asset(
        'assets/icons/Splash.png',
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}
