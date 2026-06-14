import 'package:flutter/material.dart';
import '../login/login_page.dart';

class TombolLogin extends StatelessWidget {
  const TombolLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // debug: show snackbar and print to console to verify taps
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Login tapped')),
          );
          // keep navigation after a short delay so snackbar is visible
          Future.delayed(const Duration(milliseconds: 150), () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const LoginPage(),
              ),
            );
          });
          // also log to console
          // ignore: avoid_print
          print('Tombol Login pressed');
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(
              color: Colors.blueAccent,
              width: 3,
            ),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          "Login",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.blueAccent,
          ),
        ),
      ),
    );
  }
}