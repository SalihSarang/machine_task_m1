import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/category_section/category_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/craze_deals_section.dart/craze_deals_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/location_widget.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/nearby_stores/nearby_store_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/refer_and_earn_card.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/search_bar_section/search_bar_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/top_picks_section/top_picks_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/trending_section/trending_section.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/view_all_store_btn.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8, top: 40),
        child: ListView(
          children: [
            LocationWidget(),
            SizedBox(height: 15.h),
            SearchBarSection(),
            SizedBox(height: 15.h),
            CategorySection(),
            SizedBox(height: 15.h),
            TopPicksSection(),
            SizedBox(height: 15.h),
            TrendingSection(),
            SizedBox(height: 15.h),
            CrazeDealsSection(),
            SizedBox(height: 30.h),
            ReferAndEarnCard(),
            SizedBox(height: 20.h),
            NearbyStoreSection(),
            SizedBox(height: 15.h),
            ViewAllStoreBtn(),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
