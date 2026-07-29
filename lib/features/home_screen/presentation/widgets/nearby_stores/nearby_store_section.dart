import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/nearby_stores/nearby_store_card.dart';

class NearbyStoreSection extends StatelessWidget {
  const NearbyStoreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Nearby stores",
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

        const NearbyStoreCard(),
        const NearbyStoreCard(),
      ],
    );
  }
}
