import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smart_tourism/Core/utils/constants/images.dart';
import 'package:smart_tourism/View/Profile/widget/Row%20Options/row_options.dart';
import 'package:smart_tourism/View/Profile/widget/Row%20user/row_user.dart';

class Profile extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              RowUser(),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                  onTap: () {},
                  text: "Personal Data",
                  IconName:
                      const ImageIcon(AssetImage(Assets.imagesCircleUser))),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                  onTap: () {},
                  text: "Plans",
                  IconName: const ImageIcon(AssetImage(Assets.imagesBusiness))),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                text: "Survey",
                IconName: const ImageIcon(AssetImage(Assets.imagesChecklist)),
                onTap: () {},
              ),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                text: "AI Chat",
                IconName: const ImageIcon(AssetImage(Assets.imagesMessages)),
                onTap: () {},
              ),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                  onTap: () {},
                  text: "Notifications",
                  IconName: const ImageIcon(AssetImage(Assets.imagesRinging))),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                  onTap: () {},
                  text: "Language,تغير اللغة",
                  IconName: const ImageIcon(AssetImage(Assets.imagesArabic))),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                onTap: () {},
                text: "Dark Mode",
                IconName: const ImageIcon(AssetImage(Assets.imagesDayAndNight)),
              ),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                  onTap: () {},
                  text: "About",
                  IconName: const ImageIcon(AssetImage(Assets.imagesAbout))),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                  onTap: () {},
                  text: "Delete Account",
                  IconName: const ImageIcon(AssetImage(Assets.imagesDelete))),
              SizedBox(
                height: 20.h,
              ),
              RowOptions(
                onTap: () {},
                text: "Logout",
                IconName: const ImageIcon(AssetImage(Assets.imagesLogout)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
