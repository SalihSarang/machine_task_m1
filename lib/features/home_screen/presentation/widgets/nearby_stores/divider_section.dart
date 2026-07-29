import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DividerSection extends StatelessWidget {
  const DividerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 106.w),
      child: Divider(height: 1, thickness: 1, color: const Color(0xFFE6E6E6)),
    );
  }
}
