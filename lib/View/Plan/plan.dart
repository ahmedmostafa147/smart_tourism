import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../Core/utils/constants/images.dart';

class Plan extends StatefulWidget {
  const Plan({super.key});

  @override
  State<Plan> createState() => _PlanState();
}

class _PlanState extends State<Plan> {
  List<String> selectedTypes = [];

  final List<String> tourismTypes = [
    'AI',
    'You',
  ];

  final List<Image> tourismImages = [
    Image.asset(Assets.imagesRoboticsamico),
    Image.asset(Assets.imagesInspirationpana),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Plan'),
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select What you want to do your plan',
                style: TextStyle(
                  fontSize: 20.0.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 20.0.h),

              // شبكة العرض
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // عدد الأعمدة
                  crossAxisSpacing: 10.0, // المسافة بين الأعمدة
                  mainAxisSpacing: 10.0, // المسافة بين الصفوف
                ),
                itemCount: tourismTypes.length,
                itemBuilder: (context, index) {
                  return TourismTypeItem(
                    image: tourismImages[index],
                    type: tourismTypes[index],
                    isSelected: selectedTypes.contains(tourismTypes[index]),
                    onTap: () {
                      setState(() {
                        if (selectedTypes.contains(tourismTypes[index])) {
                          selectedTypes.remove(tourismTypes[index]);
                        } else {
                          selectedTypes.add(tourismTypes[index]);
                        }
                        // التنقل بناءً على النوع المختار
                        if (tourismTypes[index] == 'AI') {
                        } else if (tourismTypes[index] == 'You') {}
                      });
                    },
                  );
                },
              ),

              SizedBox(height: 20.0.h),
              const Divider(), // خط فاصل
            ],
          ),
        ),
      ),
    );
  }
}

// عنصر الشبكة
class TourismTypeItem extends StatelessWidget {
  final String type; // نوع النشاط
  final bool isSelected; // هل هو مختار أم لا
  final VoidCallback onTap; // إجراء عند النقر
  final Image image; // صورة النشاط

  const TourismTypeItem({
    required this.type,
    required this.isSelected,
    required this.onTap,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal : Colors.grey[200],
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 100.h, child: image),
            SizedBox(height: 10.0.h),
            Text(
              type,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontSize: 16.0.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
