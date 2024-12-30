import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../injection_container.dart';

import '../auth/presentation/login/cubit/login_cubit.dart';
import 'widgets/app_bar_home.dart';
import 'widgets/container_center_home_screen.dart';
import 'widgets/may_like.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl.get<LoginCubit>(), // Use dependency injection
      child: Scaffold(
        appBar: CustomAppBarHome(),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomOptionsWidget(),
              SizedBox(height: 15.h),
              MayLikedListView(),
            ],
          ),
        ),
      ),
    );
  }
}
