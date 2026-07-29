import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class LocationWidget extends StatelessWidget {
  const LocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/location.svg',
            height: 22.w,
            width: 19.w,
          ),
          SizedBox(width: 10.w),
          Text(
            'ABCD, New Delhi',
            style: GoogleFonts.quicksand(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(width: 10.w),
          SvgPicture.asset(
            'assets/icons/down_arrow.svg',
            height: 12.w,
            width: 7.w,
          ),
        ],
      ),
    );
  }
}
