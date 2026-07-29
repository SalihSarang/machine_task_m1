import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrendingCard extends StatelessWidget {
  const TrendingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: Image.asset(
              "assets/trending/trending.jpg",
              width: 90.w,
              height: 220.h,
              fit: BoxFit.fill,
            ),
          ),

          SizedBox(width: 16.w),

          // Details
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Mithas Bhandar",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF303030),
                  ),
                ),

                SizedBox(height: 6.h),

                Text(
                  "Sweets, North Indian",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF5E5E5E),
                  ),
                ),

                SizedBox(height: 6.h),

                Text(
                  "(store location) | 6.4 kms",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF5E5E5E),
                  ),
                ),

                SizedBox(height: 10.h),

                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: 18.sp,
                      color: const Color(0xFF5E5E5E),
                    ),

                    SizedBox(width: 6.w),

                    Text(
                      "4.1",
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF5E5E5E),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Text(
                      "|",
                      style: TextStyle(
                        fontSize: 15.sp,
                        color: const Color(0xFF5E5E5E),
                      ),
                    ),

                    SizedBox(width: 10.w),

                    Text(
                      "45 mins",
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF5E5E5E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
