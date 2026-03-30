import 'package:flutter/material.dart';
import 'package:zets/pages/addPhoto.dart';
import 'package:zets/pages/explore.dart';
import 'package:zets/pages/home.dart';
import 'package:zets/pages/profile.dart';


class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}
int _currentIndex = 0;

class _NavigationPageState extends State<NavigationPage> {
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController();
    }

    @override
  void dispose() {
    super.dispose();
    pageController.dispose();
  }

  onPageChanged(int page){
    setState(() {
      _currentIndex=page;
    });
  }

  navigationTapped(int page){
    pageController.jumpToPage(page);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        child: BottomNavigationBar(
          backgroundColor: Color(0xFF0B0C10),
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Color(0xffbfc0d1),
          unselectedItemColor: Color(0xff60519b),
          currentIndex: _currentIndex,
          onTap: navigationTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.camera),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: '',
            ),
          ]
          ),
      ),
      body: PageView(
        controller: pageController,
        onPageChanged: onPageChanged,
        children: const [
          HomePage(),
          ExplorePage(),
          AddPage(),
          ProfilePage(uid: '',),
        ],
      ),
    );
  }
}