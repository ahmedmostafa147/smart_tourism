import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultSearch extends StatelessWidget {
  const ResultSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: const InputDecoration(
            hintText: 'Search...',
            border: InputBorder.none,
          ),
          onSubmitted: (query) {
            // Add your search logic here
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              // Clear search input and results
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 10, // Replace with your actual results count
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2.0,
                  margin: EdgeInsets.symmetric(
                    horizontal: 16.0.w,
                    vertical: 8.0.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Placeholder image
                      Container(
                        height: 200.h,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(
                            Icons.image,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(12.0.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Result Name $index',
                              style: TextStyle(
                                fontSize: 18.0.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8.0.h),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on,
                                  size: 16.0,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 4.0.w),
                                Expanded(
                                  child: Text(
                                    'Location $index',
                                    style: TextStyle(
                                      fontSize: 14.0.sp,
                                      color: Colors.grey,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.0.h),
                            Text(
                              'Price: \$${index * 10}',
                              style: TextStyle(
                                fontSize: 16.0.sp,
                                color: Colors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 8.0.h),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 16.0,
                                  color: Colors.orange,
                                ),
                                SizedBox(width: 4.0.w),
                                Text(
                                  'Rating: ${(4.5 - (index * 0.1)).toStringAsFixed(1)}',
                                  style: TextStyle(
                                    fontSize: 16.0.sp,
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
