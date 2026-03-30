import 'package:flutter/material.dart';
import 'package:zets/pages/sign-in.dart';
import 'package:zets/pages/sign-up.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool auth = false;
  void changePages(){
    setState(() {
      auth=!auth;
    });
  }
  @override
  Widget build(BuildContext context) {
    if(auth){
      return SignIn(changePages);
    }
    else{
      return SignUp(changePages);
    }
  }
}