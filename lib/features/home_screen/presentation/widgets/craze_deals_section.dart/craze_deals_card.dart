import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CrazeDealsCard extends StatelessWidget {
  const CrazeDealsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 344.w,
      height: 390.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF1C1C1E), Color(0xFF242426)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Stack(
        children: [
          /// Image Section
          Positioned(
            right: -10,
            top: 25.h,
            child: ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: 0.82,
                child: Image.asset(
                  "assets/craze_deals/craze_deals.png",
                  width: 155.w,
                  height: 450.h,
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ),

          /// Text Section
          Positioned(
            left: 28.w,
            top: 50.h,
            child: SizedBox(
              width: 280.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Customer favourite\ntop supermarkets",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23.sp,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                      letterSpacing: 1,
                    ),
                  ),

                  SizedBox(height: 35.h),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Explore",
                        style: TextStyle(
                          color: Color(0xFFFF9800),
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      SizedBox(width: 8.w),

                      Icon(
                        Icons.arrow_forward,
                        color: Color(0xFFFF9800),
                        size: 22.sp,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
