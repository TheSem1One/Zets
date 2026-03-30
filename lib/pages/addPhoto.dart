import 'package:flutter/material.dart';
import 'package:zets/pages/add_post.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

int _currentIndex=0;

class _AddPageState extends State<AddPage> {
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

  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
              controller: pageController,
              onPageChanged: onPageChanged,
              children: const [
              AddPostPage(),
              ],
            ),
    );
  }
}