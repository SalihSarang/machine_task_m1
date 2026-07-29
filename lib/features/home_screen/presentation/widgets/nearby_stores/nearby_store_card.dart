import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/nearby_stores/bottom_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/nearby_stores/divider_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/nearby_stores/img_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/nearby_stores/rating_and_time.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/nearby_stores/store_details.dart';

class NearbyStoreCard extends StatelessWidget {
  const NearbyStoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP SECTION
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// IMAGE
              ImgSection(),

              SizedBox(width: 14.w),

              /// STORE DETAILS
              StoreDetails(),

              SizedBox(width: 12.w),

              /// RATING + TIME
              RatingAndTime(),
            ],
          ),

          SizedBox(height: 14.h),

          /// DIVIDER
          DividerSection(),

          SizedBox(height: 14.h),

          /// BOTTOM SECTION
          BottomSection(),
        ],
      ),
    );
  }
}
