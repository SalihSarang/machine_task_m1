import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:machine_task_m1/features/home_screen/presentation/widgets/category_section/category_card.dart';
import 'package:machine_task_m1/features/home_screen/utils/category_list.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //Section Title
        Text(
          'What would you like to do today?',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: 22.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 10.w),

        //Category Cards Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisExtent: 110,
            crossAxisSpacing: 10,
          ),
          itemCount: categoryList.length,
          itemBuilder: (context, index) {
            final category = categoryList[index];
            return CategoryCard(
              imgPath: category.imagPath,
              cardText: category.categoryName,
              discountText: category.offerPercentage ?? '',
            );
          },
        ),

        //More Button
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'More',
              style: TextStyle(
                color: const Color(0xFF06C25E),
                fontSize: 14.sp,
                fontFamily: 'Quicksand',
                fontWeight: FontWeight.w700,
              ),
            ),

            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 23.w,
              color: Color(0xFF06C25E),
            ),
          ],
        ),
      ],
    );
  }
}
