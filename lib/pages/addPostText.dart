  import 'dart:io';
  import 'package:flutter/material.dart';
  import 'package:flutter/widgets.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';

  class AddPostTextPage extends StatefulWidget {
    File _file;
    AddPostTextPage(this._file, {super.key});

    @override
    State<AddPostTextPage> createState() => _AddPostTextPageState();
  }

  class _AddPostTextPageState extends State<AddPostTextPage> {
    final caption = TextEditingController();
    final location = TextEditingController();
    bool islooding = false;
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: Color(0xFF0B0C10),
        appBar: AppBar(
          iconTheme: IconThemeData(color: Color(0xffbfc0d1)),
          backgroundColor: Color(0xFF0B0C10),
          elevation: 0,
          title: Text(
            'Новий пост',
            style: TextStyle(color: Color(0xffbfc0d1)),
          ),
          centerTitle: false,
          actions: [
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: GestureDetector(
                  onTap: ()  {
                  },
                  child: Text(
                    'Опублікувати',
                    style: TextStyle(color: Colors.blue, fontSize: 15.sp),
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
            child: islooding
                ? Center(
                    child: CircularProgressIndicator(
                    color: Color(0xffbfc0d1),
                  ))
                : Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 5.h),
                          child: Row(
                            children: [
                              Container(
                                width: 65.w,
                                height: 65.h,
                                decoration: BoxDecoration(
                                  color: Colors.amber,
                                  image: DecorationImage(
                                    image: FileImage(widget._file),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.w),
                              SizedBox(
                                width: 280.w,
                                height: 60.h,
                                child: TextField(
                                  controller: caption,
                                  decoration: const InputDecoration(
                                    hintText: 'Напишіт опис до посту ....',
                                    hintStyle: TextStyle(
                                      color: Color(0xffbfc0d1), 
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.w),
                          child: SizedBox(
                            width: 280.w,
                            height: 30.h,
                            child: TextField(
                              controller: location,
                              decoration: const InputDecoration(
                                hintText: 'Додайте локацію',
                                 hintStyle: TextStyle(
                                      color: Color(0xffbfc0d1), 
                                    ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
      );
    }
  }