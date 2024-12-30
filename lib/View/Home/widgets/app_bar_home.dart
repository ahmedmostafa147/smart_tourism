import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../Core/theme/app_colors.dart';
import '../../../Core/theme/app_text_styles.dart';
import '../../../Core/utils/constants/images.dart';
import '../../auth/presentation/login/cubit/login_cubit.dart';

class CustomAppBarHome extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBarHome({Key? key}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(60.0);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.secondary,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                Image.asset(
                  Assets.imagesMessages,
                  width: 20.h,
                  height: 20.w,
                  color: AppColors.white,
                ),
                SizedBox(
                  width: 4.w,
                ),
                Text(
                  'AI Chat',
                  style: AppTextStyles.bodyLarge()
                      .copyWith(color: AppColors.white),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  Icons.pin_drop_outlined,
                  color: AppColors.white,
                ),
                const SizedBox(
                  width: 2,
                ),
                Text(
                  'Egypt',
                  style: AppTextStyles.bodyLarge()
                      .copyWith(color: AppColors.white),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.white,
                )
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: ClipRRect(
              borderRadius: const BorderRadius.all(
                Radius.circular(10),
              ),
              child: CachedNetworkImage(
                imageUrl: "",
                imageBuilder: (context, imageProvider) => Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                placeholder: (context, url) => const Center(
                  child: CircularProgressIndicator(),
                ),
                errorWidget: (context, url, error) => const Icon(
                  Icons.person,
                  size: 40,
                  color: AppColors.white,
                ),
              ),
            ),
          )
        ],
      ),
      actions: [
        IconButton(
          onPressed: () async {
            // إظهار مؤشر تحميل أثناء عملية تسجيل الخروج
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const Center(
                child: CircularProgressIndicator(),
              ),
            );

            // تنفيذ عملية تسجيل الخروج
            await context.read<LoginCubit>().logout();

            // إعادة توجيه المستخدم إلى شاشة تسجيل الدخول
            context.go('/login');
          },
          icon: const Icon(
            Icons.logout,
            color: AppColors.white,
          ),
        )
      ],
    );
  }
}
