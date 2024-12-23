import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_tourism/Core/theme/app_colors.dart';
import '../../../Core/utils/constants/images.dart';

class CustomAppBarHome extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBarHome({Key? key}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(60.0);

  @override
  Widget build(BuildContext context) {
    return AppBar(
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
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
                SizedBox(
                  width: 4.w,
                ),
                Text(
                  'AI Chat',
                  style: TextStyle(fontSize: 16.sp),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.pin_drop_outlined,
                ),
                const SizedBox(
                  width: 2,
                ),
                Text(
                  'Egypt',
                  style: TextStyle(fontSize: 16.sp),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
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
                placeholder: (context, url) =>
                    Center(child: CircularProgressIndicator()),
                errorWidget: (context, url, error) => Image.asset(
                  Assets.imagesCircleUser,
                  fit: BoxFit.fill,
                  width: 20.0,
                  height: 20.0,
                  alignment: Alignment.center,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
          )
        ],
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.logout,
          ),
        )
      ],
    );
  }
}
