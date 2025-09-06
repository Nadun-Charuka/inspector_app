import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inspector_app/core/theme/app_theme.dart';
import 'package:inspector_app/features/home/screens/help_screen.dart';
import 'package:inspector_app/features/home/screens/home_screen.dart';
import 'package:inspector_app/features/home/screens/report_screen.dart';
import 'package:inspector_app/features/home/screens/setting_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final List<Widget> pages = [
    const HomeScreen(),
    const ReportScreen(),
    const HelpScreen(),
    const SettingScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Colors for the Bottom Navigation Bar
    final Color navBarBackground = Theme.of(
      context,
    ).cardColor; // Base card color
    final Color selectedIconColor = Colors.white; // Highlight selected icon
    final Color unselectedIconColor = isDark
        ? AppColors.primaryLight
        : AppColors.primary; // unselected
    final Color buttonBackgroundColor = isDark
        ? AppColors.accentLight
        : AppColors.accent; // curved button

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Inspector"),
      ),
      body: pages[currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        color: navBarBackground,
        buttonBackgroundColor: buttonBackgroundColor,
        height: 80,
        index: currentIndex,
        animationDuration: const Duration(milliseconds: 500),
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          CurvedNavigationBarItem(
            child: Icon(
              FontAwesomeIcons.house,
              color: currentIndex == 0
                  ? selectedIconColor
                  : unselectedIconColor,
            ),
            label: "Home",
          ),
          CurvedNavigationBarItem(
            child: Icon(
              FontAwesomeIcons.fileInvoice,
              color: currentIndex == 1
                  ? selectedIconColor
                  : unselectedIconColor,
            ),
            label: "Report",
          ),
          CurvedNavigationBarItem(
            child: Icon(
              FontAwesomeIcons.hireAHelper,
              color: currentIndex == 2
                  ? selectedIconColor
                  : unselectedIconColor,
            ),
            label: "Help",
          ),
          CurvedNavigationBarItem(
            child: Icon(
              FontAwesomeIcons.gear,
              color: currentIndex == 3
                  ? selectedIconColor
                  : unselectedIconColor,
            ),
            label: "Setting",
          ),
        ],
      ),
    );
  }
}
