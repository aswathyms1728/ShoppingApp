import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Open Fashion"),
        backgroundColor: Color(0xFFEDE7F6),
        leading: IconButton(
          icon: const Icon(Icons.menu),
          color: Colors.black,
          onPressed: () {
            print("Menu clicked");
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            color: Colors.black,
            onPressed: () {
              print("Menu clicked");
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_bag),
            color: Colors.black,
            onPressed: () {
              print("Menu clicked");
            },
          ),
        ],
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                categoryCard('women'),
                SizedBox(width: 7.w),
                categoryCard('All apparel'),
              ],
            ),
            SizedBox(height: 17.h),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15.h,
                  crossAxisSpacing: 12.w,
                  childAspectRatio: 165.w / 270.h,
                ),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image takes flexible space
                        SizedBox(
                          height: 220.h,
                          width: 165.w,
                          child: Image.asset(
                            'assets/images/product1.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(height: 6.h),

                        // Product name
                        Text(
                          "Classic Denim Jacket",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey[600],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 2.h),

                        Text(
                          "Women’s Collection",
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Colors.grey[600],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}

//common function for container
Widget categoryCard(String categoryName) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 20.w),
    height: 32.h,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30.r),
      border: Border.all(color: const Color(0xFFECE7F6)),
    ),
    child: Row(
      children: [
        Text(categoryName, style: TextStyle(color: Colors.black, fontSize: 16)),
        SizedBox(width: 5),
        Icon(Icons.close, size: 20, color: Colors.black),
      ],
    ),
  );
}
