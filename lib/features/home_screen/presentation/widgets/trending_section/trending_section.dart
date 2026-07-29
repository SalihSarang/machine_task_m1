import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/trending_section/trending_card.dart';

class TrendingSection extends StatelessWidget {
  const TrendingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Trending",
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF303030),
              ),
            ),

            GestureDetector(
              onTap: () {},
              child: Text(
                "See all",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF06C167),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        SizedBox(
          height: 500.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            separatorBuilder: (_, _) => SizedBox(width: 0.w),

            itemBuilder: (context, index) {
              return SizedBox(
                width: 344.w,
                child: Column(
                  children: [
                    const TrendingCard(),

                    SizedBox(height: 16.h),

                    const TrendingCard(),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
