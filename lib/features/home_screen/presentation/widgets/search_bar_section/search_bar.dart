import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 272.w,
      height: 48.w,
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          suffixIcon: SvgPicture.asset(
            'assets/icons/search_icon.svg',
            fit: BoxFit.none,
            height: 20.w,
            width: 20.w,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(5),
            borderSide: BorderSide(color: Color(0xFFEEEEEE)),
          ),
          fillColor: Color(0xFFEEEEEE),
          hintText: 'Search for products/stores',
          hintStyle: TextStyle(
            color: Color(0xFF969696),
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(5)),
            borderSide: BorderSide(color: Color.fromARGB(255, 177, 177, 177)),
          ),
        ),
      ),
    );
  }
}
