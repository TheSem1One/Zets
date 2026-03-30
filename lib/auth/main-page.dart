import 'package:flutter/material.dart';
import 'package:zets/auth/auth-page.dart';
import 'package:zets/widgets/navigationBar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  bool changePages= true;
  @override
  Widget build(BuildContext context) {
  if(changePages){
    return NavigationPage();
  }
  else{
    return AuthPage();
  }
  }
}