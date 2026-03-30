import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
              children: [
                Container(
                  width: 375.w,
                  height: 70.h,
                  color: Color(0xFF0B0C10),
                  child: Center(
                    child: ListTile(
                      leading: ClipOval(
                        child: SizedBox(
                          width: 35.w,
                          height: 35.h,
                          child: Image.asset('assets/images/image.webp'),
                        ),
                      ),
                      title:Text(
                        'username',
                        style:TextStyle(fontSize: 13.sp,color: Color(0xFFbfc0d1)),
                        ),
                        subtitle: Text(
                        'location',
                        style:TextStyle(fontSize: 11.sp,color: Color(0xFFbfc0d1)),
                        ),
                        trailing: const Icon(Icons.more_horiz,color: Color(0xffbfc0d1),),
                    ),
                  ),
                ),
                Container(
                  width: 375.w,
                  height: 375.h,
                  child: Image.asset(
                    'assets/images/post.webp',
                    fit:BoxFit.cover
                    ),
                ),
                Container(
                  width: 375.w,
                  color: Color(0xFF0B0C10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox( width: 14.h),
                      Row(
                        children: [
                        Icon(
                          Icons.favorite_outline_outlined,
                          size: 25.w,
                          color: Color(0xffbfc0d1),
                        ),
                        SizedBox(width: 17.w,),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          child: SvgPicture.asset(
                            'assets/icons/comment.svg', 
                            height: 28.h,
                            color: Color(0xffbfc0d1),
                            ),
                        ),
                        SizedBox(width: 17.w,),
                        Icon(
                          Icons.ios_share,
                          color: Color(0xffbfc0d1),
                        ),
                        const Spacer(),
                         Padding(
                           padding: EdgeInsets.only(right: 15.w),
                           child: Icon(Icons.save_alt,color: Color(0xffbfc0d1) ,)
                         ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: 19.w,
                          top: 13.5.h,
                          bottom: 5.h
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.w),
                        child: Row(
                          children: [
                            Text(
                              'TheSem1One'+' ',  
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.bold,
                                color: Color(0xffbfc0d1)
                            ),
                            ),
                            Text(
                              'Опис до посту',  
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: Color.fromARGB(255, 151, 152, 170)
                            ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: 15.w,
                          top: 20.h,
                          bottom: 8.h
                        ),
                        child: Text('Дата', 
                          style: TextStyle(
                            fontSize: 11.sp, 
                            color: Colors.grey
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            );
  }
}