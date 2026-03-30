import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zets/model/user.dart';
import 'package:zets/pages/post.dart';

class ProfilePage extends StatefulWidget {
  final String uid;

  const ProfilePage({super.key, required this.uid});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final UserModel user = UserModel(
    uid: 'ssad-dsaasf-saffsa', 
    username: '@RedFox', 
    bio: 'Люблю пригоди та яскраві моменти', 
    profileImageUrl: 'https://i.pinimg.com/736x/cd/d6/20/cdd620af421751d220a27be4ec684058.jpg', 
    followersCount: 1200, 
    followingCount: 20);

  final List<String> postImages = [
    'https://i.pinimg.com/736x/3c/52/13/3c521365b9ac0b651ef8e097ef90c66c.jpg',
    'https://i.pinimg.com/736x/55/bf/0f/55bf0f70d3111cc8c5bb5a2441494a87.jpg',
    'https://i.pinimg.com/736x/62/85/95/628595b638f6d247e21c5235e836a6a8.jpg',
    'https://i.pinimg.com/736x/0e/fe/97/0efe9786c21d7aaf5ce69b37dc49126b.jpg',
  ];

  bool isYours = false;
  bool isFollowing = false;

  @override
  void initState() {
    super.initState();
    if (widget.uid == user.uid) {
      isYours = true;
    }
  }

  void toggleFollow() {
    setState(() {
      isFollowing = !isFollowing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Color(0xFF0B0C10),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: buildHeader(),
              ),
              SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final imageUrl = postImages[index];
                    
                    return GestureDetector(
                      onTap: () {
                        // Передаємо фіктивну Map, щоб не ламати ваш PostScreen
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => PostPage({
                              'postImage': imageUrl,
                              'caption': 'Тестовий опис для посту $index'
                            }),
                          ),
                        );
                      },
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Padding(
                            padding: EdgeInsets.all(130.h),
                            child: const CircularProgressIndicator(
                              color: Color(0xffbfc0d1),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.amber,
                        ),
                      ),
                    );
                  },
                  childCount: postImages.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      color: Color(0xFF0B0C10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 10.h),
                child: ClipOval(
                  child: SizedBox(
                    width: 80.w,
                    height: 80.h,
                    child: Image.network(
                      user.profileImageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.amber,
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 35.w),
                      Text(
                        postImages.length.toString(), 
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          color: Color(0xffbfc0d1)
                        ),
                      ),
                      SizedBox(width: 53.w),
                      Text(
                        user.followersCount.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                           color: Color(0xffbfc0d1)
                        ),
                      ),
                      SizedBox(width: 70.w),
                      Text(
                        user.followingCount.toString(),
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                          color: Color(0xffbfc0d1)
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SizedBox(width: 30.w),
                      Text(
                        'Постів',
                        style: TextStyle(fontSize: 13.sp, color: Color(0xffbfc0d1)),
                      ),
                      SizedBox(width: 25.w),
                      Text(
                        'Підписників',
                        style: TextStyle(fontSize: 13.sp, color: Color(0xffbfc0d1)),
                      ),
                      SizedBox(width: 19.w),
                      Text(
                        'Підписок',
                        style: TextStyle(fontSize: 13.sp, color: Color(0xffbfc0d1)),
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.username,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: Color(0xffbfc0d1)
                  ),
                ),
                SizedBox(height: 5.h),
                Text(
                  user.bio,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w300,
                     color: Color(0xffbfc0d1)
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          
          Visibility(
            visible: !isFollowing,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.w),
              child: GestureDetector(
                onTap: () {
                  if (!isYours) {
                    toggleFollow();
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  height: 30.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isYours ? Colors.white : Colors.blue,
                    borderRadius: BorderRadius.circular(5.r),
                    border: Border.all(
                      color: isYours ? Colors.grey.shade400 : Colors.blue,
                    ),
                  ),
                  child: isYours
                      ? const Text('Edit Your Profile')
                      : const Text(
                          'Підписатися',
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ),
          ),

          Visibility(
            visible: isFollowing,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 13.w),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        toggleFollow();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        height: 30.h,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(5.r),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: const Text('Unfollow'),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      height: 30.h,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(5.r),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: const Text(
                        'Повідомлення',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          SizedBox(height: 5.h),
          SizedBox(
            width: double.infinity,
            height: 30.h,
            child: const TabBar(
              unselectedLabelColor: Color(0xffbfc0d1),
              labelColor: Color(0xFF60519b),
              indicatorColor: Color(0xFF60519b),
              tabs: [
                Icon(Icons.grid_on),
                Icon(Icons.video_collection),
                Icon(Icons.person),
              ],
            ),
          ),
          SizedBox(height: 5.h)
        ],
      ),
    );
  }
}