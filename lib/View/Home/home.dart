import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:smart_tourism/Core/router/app_router.dart';
import 'package:smart_tourism/Core/theme/app_colors.dart';
import 'package:smart_tourism/Core/theme/app_text_styles.dart';
import 'package:smart_tourism/widget/Custom%20Material%20Button/custom_material_button.dart';
import '../../Controller/Get_Home/master_controller.dart';
import 'widgets/custom_list_title.dart';
import 'widgets/app_bar_home.dart';
import 'widgets/container_center_home_screen.dart';
import 'widgets/may_like.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarHome(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.blueGrey[900],
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(30.h)),
              ),
              clipBehavior: Clip.antiAlias,
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Discover',
                      style: AppTextStyles.head(context)
                          .copyWith(color: AppColors.teal)),
                  SizedBox(height: 15.h),
                  ContainerOPtionsSearch(),
                  SizedBox(height: 24.h),
                ],
              ),
            ),
            SizedBox(height: 15.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: CustomMaterialButton(
                  buttonText: 'Join Our Community',
                  onPressed: () {
                    context.push('/community');
                  }),
            ),
            SizedBox(height: 15.h),
            MayLikedListView(),
          ],
        ),
      ),
    );
  }
}
