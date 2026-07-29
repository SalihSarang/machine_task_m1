import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomSection extends StatelessWidget {
  const BottomSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// Space below image
        SizedBox(width: 106.w),

        /// Remaining area
        Expanded(
          child: Row(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/nearby_stores/icons/off.svg',
                    width: 26.w,
                    height: 26.h,
                  ),
                  SizedBox(width: 5.w),

                  Text(
                    "Upto 10% OFF",
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              SizedBox(width: 14.w),

              Expanded(
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/nearby_stores/icons/available_items.svg',
                      width: 26.w,
                      height: 26.h,
                    ),

                    SizedBox(width: 5.w),

                    Expanded(
                      child: Text(
                        "3400+ items available",
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
