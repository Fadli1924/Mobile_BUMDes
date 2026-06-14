import 'package:flutter/material.dart';
import 'submit_registrasi.dart';

 class RegisterPage extends StatefulWidget { 
  const RegisterPage({super.key});  

  @override
  State<RegisterPage> createState() => _RegisterPageState();
  }

  class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar:  AppBar(
      title: Text('Registrasi', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
      backgroundColor: Colors.transparent,
       centerTitle: true,  
    ),

    body: SafeArea(
      bottom: false,  
       child: ListView( 
        padding: EdgeInsets.symmetric(horizontal: 12),  
        children: [  
        Image.asset('assets/img/register-logo.jpg',  height:  300,fit: BoxFit.fill),  
        TextField(decoration: InputDecoration(labelText: "Nama Lengkap", prefixIcon: Icon(Icons.account_circle_outlined))),  
        SizedBox(height: 15),
        TextField(decoration: InputDecoration(labelText: "Email", prefixIcon: Icon(Icons.email_outlined))),
        SizedBox(height: 15),
        TextField(decoration: InputDecoration(labelText: "NO. Hp", prefixIcon: Icon(Icons.lock_outline))),
        SizedBox(height: 15),
        TextField( 
          obscureText: true, 
          decoration: InputDecoration(  
            labelText: "Password", 
            prefixIcon: Icon(Icons.lock_outline) 
          )
        ),
        SizedBox(height: 15),
        SubmitRegistrasi(), 
        SizedBox (height: 15) 
        ],
        ),
        ),
        );
        }
        }