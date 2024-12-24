import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_tourism/Core/theme/app_text_styles.dart';

class MayLikedListView extends StatelessWidget {
  const MayLikedListView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 15.h),
        _buildSection(context, "Places", Icons.place),
        SizedBox(height: 15.h),
        _buildSection(context, "Hotels", Icons.hotel),
        SizedBox(height: 15.h),
        _buildSection(context, "Restaurants", Icons.restaurant),
      ],
    );
  }

  Widget _buildSection(BuildContext context, String title, IconData icon) {
    // بيانات مؤقتة
    final items = [
      {
        "imgLink": "https://via.placeholder.com/150",
        "title": "Beautiful $title 1",
        "location": "Location 1",
        "price": 150.0,
      },
      {
        "imgLink": "https://via.placeholder.com/150",
        "title": "Beautiful $title 2",
        "location": "Location 2",
        "price": 200.0,
      },
      {
        "imgLink": "https://via.placeholder.com/150",
        "title": "Beautiful $title 3",
        "location": "Location 3",
        "price": 100.0,
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.blueGrey),
              SizedBox(width: 8.w),
              Text(
                title,
                style: AppTextStyles.head(context).copyWith(fontSize: 18.sp),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          SizedBox(
            height: 280.h, // لضبط ارتفاع الكروت
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Container(
                  width: 170.w, // عرض الكرت
                  margin: EdgeInsets.symmetric(horizontal: 8.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(15.r)),
                        child: Image.network(
                          item["imgLink"]! as String,
                          height: 150.h,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item["title"]! as String,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              item["location"]! as String,
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: Colors.grey,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              '\$${item["price"]}',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.blueGrey,
                              ),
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
