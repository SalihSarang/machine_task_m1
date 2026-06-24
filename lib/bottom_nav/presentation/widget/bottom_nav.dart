import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> iconPaths = [
      'assets/icons/Bottom nav/home_icon.svg',
      'assets/icons/Bottom nav/cart.svg',
      'assets/icons/Bottom nav/my_orders.svg',
      'assets/icons/Bottom nav/account.svg',
    ];

    final List<String> labels = ["Home", "Cart", "My Order", "Account"];

    return Container(
      height: 140.h,
      decoration: BoxDecoration(
        color: const Color(0xFFF7F7F7),
        border: Border(top: BorderSide(color: Colors.grey.shade300, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(
          iconPaths.length,
          (index) => GestureDetector(
            onTap: () => onTap(index),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 55.w,
                  height: 55.h,
                  child: SvgPicture.asset(
                    iconPaths[index],
                    colorFilter: ColorFilter.mode(
                      selectedIndex == index
                          ? const Color(0xFF2ECC71)
                          : const Color(0xFF8A8A8A),
                      BlendMode.srcIn,
                    ),
                  ),
                ),

                SizedBox(height: 6.h),

                Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700,
                    color: selectedIndex == index
                        ? const Color(0xFF2ECC71)
                        : const Color(0xFF6F6F6F),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
