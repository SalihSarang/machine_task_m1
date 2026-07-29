import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/craze_deals_section.dart/craze_deals_card.dart';

class CrazeDealsSection extends StatelessWidget {
  const CrazeDealsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          'Craze deals',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700),
        ),

        SizedBox(height: 10.h),
        SizedBox(
          height: 390.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 2,
            separatorBuilder: (_, _) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              return SizedBox(width: 350.w, child: const CrazeDealsCard());
            },
          ),
        ),
      ],
    );
  }
}
