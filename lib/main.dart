import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:machine_task_m1/bottom_nav/presentation/screens/main_screen.dart';
import 'package:machine_task_m1/notification_screen/presentation/screens/notification_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 1917),
      minTextAdapt: true,
      child: MaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
          textTheme: GoogleFonts.quicksandTextTheme(
            ThemeData(useMaterial3: true).textTheme,
          ),
        ),

        home: MainScreen(),
      ),
    );
  }
}
