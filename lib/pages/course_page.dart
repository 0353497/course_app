import 'package:course_app/components/course_list_tile.dart';
import 'package:course_app/components/course_search_bar.dart';
import 'package:course_app/components/filter_course_button.dart';
import 'package:course_app/models/course.dart';
import 'package:course_app/providers/courses_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CoursePage extends StatefulWidget {
  const CoursePage({super.key});

  @override
  State<CoursePage> createState() => _CoursePageState();
}

class _CoursePageState extends State<CoursePage> {
  String selectedFilter = "All";
  final CoursesProvider coursesProvider = Get.find<CoursesProvider>();
  List<Course> filteredCourses = [];

  @override
  void initState() {
    super.initState();
    filteredCourses = coursesProvider.allCourses;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Course",
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                Image.asset("assets/illustrations/15.png", height: 50),
              ],
            ),
            CourseSearchBar(),
            SizedBox(),
            Row(
              spacing: 12,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Color(0xffceecfe),
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        Transform.scale(
                          scale: 1.3,
                          child: Transform.translate(
                            offset: Offset(12, -14),
                            child: Image.asset("assets/illustrations/11.png"),
                          ),
                        ),
                        Align(
                          alignment: Alignment(1, .6),
                          child: Container(
                            width: Get.width * .2,
                            height: 30,
                            padding: EdgeInsets.symmetric(
                              horizontal: 2,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xfff3fbff),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                            ),
                            child: Text(
                              "Language",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Get.theme.colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 120,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Container(
                            padding: EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Color(0xffEFE0FF),
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        Transform.scale(
                          scale: 1.3,
                          child: Transform.translate(
                            offset: Offset(12, -14),
                            child: Image.asset("assets/illustrations/12.png"),
                          ),
                        ),
                        Align(
                          alignment: Alignment(1, .6),
                          child: Container(
                            width: Get.width * .2,
                            height: 30,
                            padding: EdgeInsets.symmetric(
                              horizontal: 2,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Color(0xffF8F2FF),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                            ),
                            child: const Text(
                              "Painting",
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Color(0xff9065BE),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Text(
              "Choose your course",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            Row(
              spacing: 24,
              children: [
                FilterCourseButton(
                  filter: "All",
                  selectedFilter: selectedFilter,
                  index: 0,
                  onChangedFilter: handlefilter,
                ),
                FilterCourseButton(
                  filter: "Populiar",
                  selectedFilter: selectedFilter,
                  index: 1,
                  onChangedFilter: handlefilter,
                ),
                FilterCourseButton(
                  filter: "New",
                  index: 2,
                  selectedFilter: selectedFilter,
                  onChangedFilter: handlefilter,
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filteredCourses.length,
                itemBuilder: (context, index) {
                  final Course course = filteredCourses[index];
                  return CourseListTile(course: course);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void handlefilter(String filter) {
    if (filter == "All") {
      filteredCourses = coursesProvider.allCourses;
    }
    if (filter == "Populiar") {
      filteredCourses = coursesProvider.allCourses
          .where((course) => course.followers > 1500)
          .toList();
    }
    if (filter == "New") {
      filteredCourses = coursesProvider.allCourses
          .where(
            (course) =>
                course.createdAt.isBefore(DateTime.now().subtract(7.days)),
          )
          .toList();
    }
    setState(() {
      selectedFilter = filter;
    });
  }
}
