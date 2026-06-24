import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ImgSection extends StatelessWidget {
  const ImgSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.r),
      child: Image.asset(
        "assets/nearby_stores/nearby_stores.jpg",
        width: 87.w,
        height: 190.h,
        fit: BoxFit.cover,
      ),
    );
  }
}
