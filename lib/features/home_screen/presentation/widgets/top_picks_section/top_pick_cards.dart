import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopPickCards extends StatelessWidget {
  final Color cardColor;
  const TopPickCards({super.key, required this.cardColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        height: 200.h,
        width: 374.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: cardColor,
        ),
        child: Stack(
          children: [
            Positioned(
              left: 25,
              top: 50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DISCOUNT\n25% ALL\nFRUITS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Poppins',
                      height: 1.2,
                    ),
                  ),

                  SizedBox(height: 40.h),

                  InkWell(
                    onTap: () {},
                    child: Container(
                      height: 32.w,
                      width: 160.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF8918),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'CHECK NOW',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              right: 1,
              bottom: 0,
              child: Image.asset(
                'assets/top_picks_for_you/top_picks_for_you.png',
                width: 205.w,
                height: 197.w,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
