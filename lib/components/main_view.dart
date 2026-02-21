import 'package:course_app/pages/account_page.dart';
import 'package:course_app/pages/course_page.dart';
import 'package:course_app/pages/home_page.dart';
import 'package:course_app/pages/message_page.dart';
import 'package:course_app/pages/search_page.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

import 'own_nav_bar.dart';

class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  final PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: pageController,
        physics: NeverScrollableScrollPhysics(),
        children: [
          HomePage(),
          CoursePage(),
          SearchPage(),
          MessagePage(),
          AccountPage(),
        ],
      ),
      bottomNavigationBar: OwnNavBar(
        onValue: (value) {
          pageController.animateToPage(
            value,
            duration: 200.milliseconds,
            curve: Curves.easeInOut,
          );
        },
      ),
    );
  }
}
