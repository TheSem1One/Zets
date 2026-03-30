import 'package:flutter/material.dart';
import 'package:zets/widgets/postWidget.dart';

class PostPage extends StatelessWidget {
  final snapshot;
  PostPage(this.snapshot, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B0C10),
      body: SafeArea(child: PostWidget()),
    );
  }
}