import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zets/widgets/postWidget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Color(0xFF0B0C10),
    appBar: AppBar(
      centerTitle: true,
      elevation: 0,
      title: SizedBox(
        width: 220.w,
        height: 28.h,
        child: Image.asset('assets/images/Zest-purple.png')
      ),
      leading: IconButton(
        onPressed: () {},
          icon: Icon(Icons.camera_enhance,color: Color(0xFF60519b),)
        ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.messenger_outline_sharp,color: Color(0xFF60519b)),
        )
      ],
      backgroundColor: const Color(0xFF0B0C10),
    ),
    body: CustomScrollView(
      slivers: [
        SliverList(delegate: SliverChildBuilderDelegate(
          (context, index){
            return PostWidget();
          },
          childCount: 3,
          ),
        ),
      ],
    ),
    );
  }
}
