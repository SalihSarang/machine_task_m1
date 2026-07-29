import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/top_picks_section/top_pick_cards.dart';

class TopPicksSection extends StatelessWidget {
  const TopPicksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Section title
        Text(
          'Top picks for you',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 15.h),

        CarouselSlider(
          items: const [
            TopPickCards(cardColor: Color(0xFF06C25E)),

            TopPickCards(cardColor: Color(0xFF685BCB)),
          ],
          options: CarouselOptions(
            viewportFraction: 1,
            enlargeCenterPage: false,
            autoPlay: false,
            enableInfiniteScroll: false,
          ),
        ),
      ],
    );
  }
}
