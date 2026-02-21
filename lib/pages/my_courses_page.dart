import 'package:course_app/components/course_card_over_view_container.dart';
import 'package:course_app/components/homepage_progress_container.dart';
import 'package:course_app/components/main_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyCoursesPage extends StatelessWidget {
  const MyCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
        title: Text(
          "My Courses",
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 32,
            children: [
              HomepageProgressContainer(progress: .75, showMyCourses: false),
              Expanded(
                child: GridView.count(
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1.3,
                  children: [
                    CourseCardOverViewContainer(
                      name: "Product Design v1.0",
                      mainColor: Color(0xffec7b9c),
                      accentColor: Color(0xffffe7ee),
                      completedLessons: 14,
                      totalLessons: 24,
                    ),
                    CourseCardOverViewContainer(
                      name: "Flutter Development",
                      mainColor: Color(0xff3d5cff),
                      accentColor: Color(0xffbad6ff),
                      completedLessons: 12,
                      totalLessons: 18,
                    ),
                    CourseCardOverViewContainer(
                      name: "Visual Design",
                      mainColor: Color(0xff398a80),
                      accentColor: Color(0xffbae0db),
                      completedLessons: 10,
                      totalLessons: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
