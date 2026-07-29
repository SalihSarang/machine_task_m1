import 'package:flutter/material.dart';
import 'package:machine_task_m1/features/bottom_nav/presentation/widget/bottom_nav.dart';
import 'package:machine_task_m1/features/home_screen/presentation/screens/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),

    const Center(child: Text("Cart Screen", style: TextStyle(fontSize: 24))),

    const Center(
      child: Text("My Order Screen", style: TextStyle(fontSize: 24)),
    ),

    const Center(child: Text("Account Screen", style: TextStyle(fontSize: 24))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],

      bottomNavigationBar: CustomBottomNav(
        selectedIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
