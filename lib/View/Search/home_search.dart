import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_tourism/Core/router/app_router.dart';

class HomeSearchScreen extends StatelessWidget {
  const HomeSearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Home'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            GestureDetector(
              onTap: () {
                context.push('/result_search');
              },
              child: Container(
                height: 50.h,
                padding:
                    EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 12.0.h),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(20.0.r),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 8.0.w),
                    const Text(
                      'Search for places...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16.0.h),

            // Search Results Section
            Expanded(
              child: ListView(
                children: [
                  // Hotels Section
                  _SectionWithTitle(
                    title: 'Hotels',
                    items: List.generate(
                      3,
                      (index) => _CustomCard(
                        title: 'Hotel ${index + 1}',
                        location: 'Location ${index + 1}',
                        imgUrl: 'https://via.placeholder.com/150',
                      ),
                    ),
                  ),

                  // Restaurants Section
                  _SectionWithTitle(
                    title: 'Restaurants',
                    items: List.generate(
                      3,
                      (index) => _CustomCard(
                        title: 'Restaurant ${index + 1}',
                        location: 'Location ${index + 1}',
                        imgUrl: 'https://via.placeholder.com/150',
                      ),
                    ),
                  ),

                  // Places Section
                  _SectionWithTitle(
                    title: 'Places',
                    items: List.generate(
                      3,
                      (index) => _CustomCard(
                        title: 'Place ${index + 1}',
                        location: 'Location ${index + 1}',
                        imgUrl: 'https://via.placeholder.com/150',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Section with Title and List of Items
class _SectionWithTitle extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const _SectionWithTitle({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.0.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8.0.h),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: items,
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Card Widget for Items
class _CustomCard extends StatelessWidget {
  final String title;
  final String location;
  final String imgUrl;

  const _CustomCard({
    required this.title,
    required this.location,
    required this.imgUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 8.0.w),
      child: SizedBox(
        width: 150.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
              child: Image.network(
                imgUrl,
                width: double.infinity,
                height: 100.h,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style:
                        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    location,
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
