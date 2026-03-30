import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUp extends StatefulWidget {
  final VoidCallback show;
  const SignUp(this.show,{super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final email= TextEditingController();
  FocusNode emailFocus = FocusNode();
  final nickName= TextEditingController();
  FocusNode nickNameFocus = FocusNode();
  final password= TextEditingController();
  FocusNode passwordFocus = FocusNode();
  final passwordConfirme= TextEditingController();
  FocusNode passwordConfirmeFocus = FocusNode();
 @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color(0xFF0B0C10),
    body: SafeArea( 
      child: SingleChildScrollView( 
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(height: 50.h), 
              Center(
                child: Image.asset('assets/images/Zest-purple.png', height: 80.h),
              ),
              SizedBox(height: 40.h),
              Center(
                child: CircleAvatar(
                  radius: 34.r,
                  backgroundColor: const Color(0xFF60519b),
                  backgroundImage: const AssetImage('assets/images/image.webp'),
                ),
              ),
              SizedBox(height: 40.h),
              textField(email, Icons.email, "Введіть пошту", emailFocus),
              SizedBox(height: 15.h),
              textField(nickName, Icons.person, "Введіть нікнейм", nickNameFocus),
              SizedBox(height: 15.h),
              textField(password, Icons.lock, "Введіть пароль", passwordFocus),
              SizedBox(height: 15.h),
              textField(passwordConfirme, Icons.lock, "Введіть пароль повторно", passwordConfirmeFocus),
              SizedBox(height: 25.h),
              register(),
              SizedBox(height: 15.h),
              haveAccount(),
              SizedBox(height: 20.h), 
            ],
          ),
        ),
      ),
    ),
  );
}

  Padding haveAccount() {
    return Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Маєте акаунт?", 
                  style:TextStyle(
                    fontSize: 13.sp,
                    color: Color.fromARGB(255, 223, 224, 231)
                )),
               GestureDetector(
                  onTap: widget.show,
                  child:  Text(
                  "Авторизуйтесь тут",
                  style:TextStyle(
                    fontSize: 13.sp,
                    color: Color(0xFF60519b),
                    fontWeight: FontWeight.bold
                )),
                )
              ],
            ),
          );
  }

  Widget register() {
    return Padding(
             padding:  EdgeInsets.symmetric(horizontal: 15.w),
             child: Container(
              alignment: Alignment.center,
              width: double.infinity, 
              height: 44.h,
              decoration: BoxDecoration(
                color: Color(0xFF60519b),
                borderRadius: BorderRadius.circular(10.w)
                ),
                child: Text('Зареєстуватися',  
                style:TextStyle(
                  fontSize: 23.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                )),
              ),
           );
  }

  Widget textField(TextEditingController controller, IconData icon, String type,FocusNode focusNode) {
    return   Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
                height: 44.h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(5.r),
                ),
      
                child: TextField(
                  style: TextStyle(fontSize: 18.sp, color: Color(0xFF60519b)),
                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    hintText: type,
                    prefixIcon: Icon(
                      icon,
                      color : focusNode.hasFocus? Color(0xFF60519b):Color(0xffbfc0d1)),
                    contentPadding: EdgeInsets.symmetric(horizontal: 15.w,vertical: 15.h),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.r,),
                    borderSide: BorderSide(color: Colors.grey,width: 2.w)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(5.r),
                      borderSide: BorderSide(color: Colors.black,width: 2.w),
                      ),
                    )
                  ),
              ),
    );
  }
}