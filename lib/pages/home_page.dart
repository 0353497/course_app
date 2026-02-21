import 'package:course_app/components/homepage_progress_container.dart';
import 'package:course_app/pages/my_courses_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Column(
            children: [
              Container(color: Get.theme.colorScheme.primary, height: 200),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              clipBehavior: Clip.none,
              child: Column(
                spacing: 24,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Hi, Kristin",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Get.theme.colorScheme.onPrimary,
                        ),
                      ),
                      Image.asset("assets/illustrations/15.png", height: 50),
                    ],
                  ),
                  Text(
                    "Let's start learning",
                    style: TextStyle(color: Get.theme.colorScheme.onPrimary),
                  ),
                  InkWell(
                    onTap: () => Get.to(() => MyCoursesPage()),
                    child: HomepageProgressContainer(progress: .76),
                  ),
                  SizedBox(
                    height: Get.height * .2,
                    child: SingleChildScrollView(
                      clipBehavior: Clip.none,
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 24,
                        children: [
                          HomepageHiglightContainer1(),
                          HomepageHighlightContainer2(),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Learning plan",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                      LearningPlanContainer(),
                    ],
                  ),
                  Container(
                    width: double.maxFinite,
                    height: Get.height * .2,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xffefe0ff),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 12,
                            children: [
                              Text(
                                "Meetup",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 24,
                                  color: Color(0xff440687),
                                ),
                              ),
                              Flexible(
                                child: Text(
                                  "Off-line exchange of learning experiences",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff440687),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/illustrations/10.png",
                                height: Get.height * .15,
                                fit: BoxFit.fitHeight,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class LearningPlanContainer extends StatelessWidget {
  const LearningPlanContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: Get.height * .15,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Get.isDarkMode
            ? Get.theme.colorScheme.secondaryContainer
            : Get.theme.colorScheme.surfaceContainer,
        boxShadow: [
          BoxShadow(
            color: Get.theme.colorScheme.secondary,
            offset: Offset(0, 6),
            blurRadius: 2,
          ),
        ],
      ),
      child: Column(
        spacing: 12,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 12,
                children: [
                  CircularProgressIndicator(
                    value: 40 / 45,
                    color: Get.theme.colorScheme.secondary,
                    backgroundColor: Get.theme.colorScheme.tertiary,
                  ),
                  Text(
                    "Packaging Design",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
                  ),
                ],
              ),
              Row(
                children: [
                  Text("40"),
                  Text(
                    "/ 45",
                    style: TextStyle(color: Get.theme.colorScheme.secondary),
                  ),
                ],
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 12,
                children: [
                  CircularProgressIndicator(
                    value: 6 / 24,
                    color: Get.theme.colorScheme.secondary,
                    backgroundColor: Get.theme.colorScheme.tertiary,
                  ),
                  Text(
                    "Product Design",
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
                  ),
                ],
              ),
              Row(
                children: [
                  Text("6"),
                  Text(
                    "/ 24",
                    style: TextStyle(color: Get.theme.colorScheme.secondary),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class HomepageHighlightContainer2 extends StatelessWidget {
  const HomepageHighlightContainer2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * .9,
      height: double.maxFinite,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xffceecfe),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset("assets/illustrations/9.png"),
          Flexible(
            child: Text(
              "Review your mistakes!",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class HomepageHiglightContainer1 extends StatelessWidget {
  const HomepageHiglightContainer1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * .7,
      height: double.maxFinite,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xffceecfe),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
                  child: Text(
                    "What do you want to learn today ?",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Color(0xffff570f)),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(4),
                      ),
                    ),
                    padding: WidgetStatePropertyAll(
                      EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    "Get Started",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Transform.scale(
              scale: 1.6,
              child: Image.asset("assets/illustrations/8.png"),
            ),
          ),
        ],
      ),
    );
  }
}
