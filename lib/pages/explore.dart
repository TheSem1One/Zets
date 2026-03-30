import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:zets/pages/post.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final TextEditingController _searchController = TextEditingController();

  final List<String> mockPosts = [
    'https://i.pinimg.com/736x/cd/0d/d4/cd0dd4f9a58b414523102de96cdd301e.jpg',
    'https://yt3.googleusercontent.com/gdcDXKss9xkiEp8grfXs8dMDKaDM6x0Ga2x2QTGIpGugQKkCUxq5PpN2aEmcdbDtuF3DUVM-cg=s900-c-k-c0x00ffffff-no-rj',
    'https://i.pinimg.com/736x/44/55/d1/4455d112026d6f4e92995e348f64fb4f.jpg',
    'https://i.pinimg.com/736x/6c/d5/38/6cd5383d400bfb2945c79845120dc486.jpg',
    'https://i.pinimg.com/736x/1b/77/2d/1b772d75fdd7bf4ebc255b717f7e46c9.jpg',
    'https://i.pinimg.com/736x/5e/8c/51/5e8c51327816359990e7d9bc9c529ca4.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQk-wx94vofGNtI7ouLTcu7bh9HuCU5SOhQtQ&s',
    'https://i.pinimg.com/736x/37/0f/2c/370f2c75557bdece1248e8df073f2e80.jpg',
    'https://images.cybersport.ru/images/material-card/plain/f1/f1568f11-3a44-4eda-ba74-108985bba114.webp@jpg',
  ];

  @override
  void dispose() {
    _searchController.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0C10),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            buildSearchBox(),
            SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final imageUrl = mockPosts[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => PostPage({
                            'postImage': imageUrl,
                            'caption': 'Post from Explore #$index',
                          }),
                        ),
                      );
                    },
                    child: Container(
                      color: const Color(0xff1f2833),
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
                childCount: mockPosts.length,
              ),
              gridDelegate: SliverQuiltedGridDelegate(
                crossAxisCount: 3,
                mainAxisSpacing: 3,
                crossAxisSpacing: 3,
                pattern: const [
                  QuiltedGridTile(2, 1),
                  QuiltedGridTile(2, 2),
                  QuiltedGridTile(1, 1),
                  QuiltedGridTile(1, 1),
                  QuiltedGridTile(1, 1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter buildSearchBox() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        child: Container(
          height: 42.h,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: TextField(
            controller: _searchController,
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              hintText: 'Search...',
              hintStyle: const TextStyle(color: Colors.grey),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10.h),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear, color: Colors.grey, size: 18),
                onPressed: () => _searchController.clear(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}