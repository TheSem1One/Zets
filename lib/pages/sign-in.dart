import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignIn extends StatefulWidget {
  final VoidCallback show;
  const SignIn(this.show,{super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final email= TextEditingController();
  FocusNode email_Focus = FocusNode();
  final password= TextEditingController();
  FocusNode password_Focus = FocusNode();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0B0C10),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(width: 96.w,height: 100.h),
            Center(
              child: Image.asset('assets/images/Zest-purple.png'),
            ),
            SizedBox(height: 120.h),
            textField(email,Icons.email, "Введіть пошту", email_Focus),
            SizedBox(height: 15.h),
            textField(password,Icons.lock, "Введіть пароль", password_Focus),
            SizedBox(height: 10.h,),
            forgotPassword(),
            SizedBox(height: 10.h,),
            login(),
            SizedBox(height: 10.h,),
            newAccount()
          ],
        ),
      ),
    );
  }

  Padding newAccount() {
    return Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "Немаєте акаунту?", 
                  style:TextStyle(
                    fontSize: 13.sp,
                    color: Color.fromARGB(255, 218, 219, 233)
                  )
                ),
                GestureDetector(
                  onTap: widget.show,
                  child:  Text(
                  "Реєструйтесь прямо зараз!",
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

  Widget login() {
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
                child: Text('Ввійти в свій акаунт',  
                style:TextStyle(
                  fontSize: 23.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                )),
              ),
           );
  }

  Widget forgotPassword() {
    return Padding(
            padding:  EdgeInsets.symmetric(horizontal: 15.w),
            child: Text(
              'Забули свій пароль?',
              style:TextStyle(
                fontSize: 13.sp,
                color: Color(0xFF60519b),
                fontWeight: FontWeight.bold,
                )),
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
                  style: TextStyle(fontSize: 18.sp, color: Colors.black),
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