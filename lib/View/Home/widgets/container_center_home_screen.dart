import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../Core/utils/constants/images.dart';

class ContainerOPtionsSearch extends StatelessWidget {
  const ContainerOPtionsSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomOptionsWidget();
  }
}

class CustomOptionsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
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
      ],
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
