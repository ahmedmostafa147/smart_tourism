import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../Core/theme/app_colors.dart';
import '../../../Core/theme/app_text_styles.dart';
import '../../../Core/utils/constants/images.dart';
import '../../../widget/custom_material_button.dart';

class CustomOptionsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
        color: AppColors.secondary,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('Discover',
                    style: AppTextStyles.head().copyWith(
                        color: AppColors.white,
                        fontFamily: AppTextStyles.mano)),
              ],
            ),
            SizedBox(height: 15.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomOption(
                    onTap: () {},
                    icon: ImageIcon(AssetImage(Assets.imagesRestaurant)),
                    label: 'Restaurant'),
                CustomOption(
                    onTap: () {},
                    icon: ImageIcon(AssetImage(Assets.imagesBedAlt)),
                    label: 'Hotel'),
              ],
            ),
            SizedBox(height: 15.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomOption(
                    onTap: () {},
                    icon: ImageIcon(AssetImage(Assets.imagesBuilding)),
                    label: 'Places'),
                CustomOption(
                    onTap: () {},
                    icon: ImageIcon(AssetImage(Assets.imagesBallot)),
                    label: 'To Do List'),
              ],
            ),
            SizedBox(height: 15.h),
            CustomMaterialButton(
                buttonText: 'Join Our Community',
                onPressed: () {
                  context.push('/community');
                }),
            SizedBox(height: 15.h),
          ],
        ),
      ),
    );
  }
}

class CustomOption extends StatelessWidget {
  final ImageIcon icon;
  final String label;
  final VoidCallback onTap;

  const CustomOption(
      {Key? key, required this.icon, required this.label, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160.w,
        height: 50.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.teal[300],
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              icon,
              SizedBox(
                width: 10.w,
              ),
              Text(
                label,
                style: TextStyle(color: Colors.white, fontSize: 17.0.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
