import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultSurvey extends StatelessWidget {
  ResultSurvey({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Survey Results'),
      ),
      body: Column(children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            'Results of Survey ',
            style: TextStyle(
              fontSize: 20.0.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(height: 20.h),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 5.0,
              mainAxisSpacing: 5.0,
            ),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Card(
                color: Colors.white,
                elevation: 2.0,
                child: Center(
                  child: Text(
                    '',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14.sp,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            },
          ),
        ]),
      ]),
    );
  }
}
