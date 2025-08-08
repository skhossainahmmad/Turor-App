import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:tutor_app/core/const/app_color.dart';
import 'package:tutor_app/features/daily_schedule_sceen.dart';

import 'package:tutor_app/features/profile/profile_screen.dart';
import 'package:tutor_app/features/light_favorite_tutors_screen.dart';
import 'package:tutor_app/features/messages.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<BottomBar> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    ProfileScreen(),
    Messages(),
    LightFavoriteTutors(),
    DailySchedule(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: _screens[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(.1)),
          ],
        ),
        child: SafeArea(
          child: Container(
            color: AppColor.ashColor,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: GNav(
                backgroundColor: AppColor.ashColor,
                tabBackgroundColor: AppColor.primaryColor,
                rippleColor: Colors.grey[300]!,
                hoverColor: Colors.grey[100]!,
                gap: 8,
                activeColor: Colors.white,
                iconSize: 24,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                duration: const Duration(milliseconds: 400),
                tabBorderRadius: 100,
                color: Colors.white,
                selectedIndex: _selectedIndex,
                onTabChange: (index) {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                tabs: [
                  GButton(
                    icon: Icons.person,
                    text: 'Profile',
                    textStyle: TextStyle(
                      fontFamily: "Chakra Petch", // Specific to this tab
                      fontSize: 14,
                      color: Color(0xFFF2F2F2),
                    ),
                  ),
                  GButton(
                    icon: Icons.date_range,
                    text: 'Messages',
                    textStyle: TextStyle(
                      fontFamily: "Chakra Petch", // Specific to this tab
                      fontSize: 14,
                      color: AppColor.textPrimaryColor,
                    ),
                  ),
                  GButton(
                    icon: Icons.favorite,
                    text: 'Favorites',
                    textStyle: TextStyle(
                      fontFamily: "Chakra Petch", // Specific to this tab
                      fontSize: 14,
                      color: AppColor.textPrimaryColor,
                    ),
                  ),

                  GButton(
                    icon: Icons.date_range,
                    text: 'Schedule',
                    textStyle: TextStyle(
                      fontFamily: "Chakra Petch", // Specific to this tab
                      fontSize: 14,
                      color: AppColor.textPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
