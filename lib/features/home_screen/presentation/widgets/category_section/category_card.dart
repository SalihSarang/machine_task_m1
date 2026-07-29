import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryCard extends StatelessWidget {
  final String imgPath;
  final String cardText;
  final String discountText;

  const CategoryCard({
    super.key,
    required this.imgPath,
    required this.cardText,
    required this.discountText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 70.w,
              width: 70.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    offset: Offset(0, 2),
                    color: Colors.black12,
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Image.asset(imgPath, fit: BoxFit.contain, height: 45.h),
              ),
            ),

            if (discountText.isNotEmpty)
              Positioned(
                top: -2,
                right: -2,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF9C37EC),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    "$discountText Off",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 8.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 10),

        SizedBox(
          width: 80.w,
          child: Text(
            cardText,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14.w,
              fontFamily: 'Quicksand',
              fontWeight: FontWeight.w500,
              height: 1,
            ),
          ),
        ),
      ],
    );
  }
}
