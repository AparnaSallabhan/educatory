import 'package:educatory/view/enter_email_screen.dart';
import 'package:educatory/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:educatory/utils/common_functions.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 3));

      try {
        final token = await CommonFunctions.getToken();

        if (token != null && token.isNotEmpty) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const EnterEmailScreen()),
          );
        }
      } catch (e) {
        print('Error checking token: $e');
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const EnterEmailScreen()),
        );
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png'),
            const SizedBox(height: 24),
            const Text(
              'educatory',
              style: TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.w700,
                color: Color(0xff131842),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
