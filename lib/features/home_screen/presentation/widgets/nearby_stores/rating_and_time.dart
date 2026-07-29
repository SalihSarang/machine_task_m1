import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingAndTime extends StatelessWidget {
  const RatingAndTime({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: [
            Icon(Icons.star, size: 16.sp, color: const Color(0xFF555555)),

            SizedBox(width: 4.w),

            Text(
              "4.1",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF4A4A4A),
              ),
            ),
          ],
        ),

        SizedBox(height: 18.h),

        Text(
          "45 mins",
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: const Color(0xFFFF8C00),
          ),
        ),
      ],
    );
  }
}
