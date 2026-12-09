import 'package:flutter/material.dart';
import 'package:nutriar/pages/welcome_page.dart';
import 'welcome_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  void initState() {
    super.initState();

    // Delay 2 detik lalu pindah ke WelcomePage
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const WelcomePage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Image.asset(
          'assets/logo_remove.png',
          width: MediaQuery.of(context).size.width * 0.6,
        ),
      ),
    );
  }
}