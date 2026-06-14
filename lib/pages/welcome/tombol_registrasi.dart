import 'package:flutter/material.dart';

import '../registrasi/registrasi_page.dart';

class TombolRegistrasi extends StatelessWidget {
  const TombolRegistrasi({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      width: double.infinity,

      child: ElevatedButton(
        onPressed: () {
          // debug: show snackbar and print to console to verify taps
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Registrasi tapped')),
          );
          // keep navigation after a short delay so snackbar is visible
          Future.delayed(const Duration(milliseconds: 150), () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const RegisterPage(),
              ),
            );
          });
          // also log to console
          // ignore: avoid_print
          print('Tombol Registrasi pressed');
        },

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),

        child: const Text(
          "Registrasi",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}