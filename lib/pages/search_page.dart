import 'package:course_app/components/course_list_tile.dart';
import 'package:course_app/components/course_search_bar.dart';
import 'package:course_app/data/categories.dart';
import 'package:course_app/models/course.dart';
import 'package:course_app/providers/courses_provider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final List<Categories> selectedCategores = [];

  final CoursesProvider coursesProvider = Get.find<CoursesProvider>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 32),
            CourseSearchBar(),
            SizedBox(
              height: 60,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 12,
                  children: Categories.values.map((categorie) {
                    return InkWell(
                      onTap: () {
                        if (selectedCategores.contains(categorie)) {
                          setState(() {
                            selectedCategores.remove(categorie);
                          });
                        } else {
                          setState(() {
                            selectedCategores.add(categorie);
                          });
                        }
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: selectedCategores.contains(categorie)
                              ? Get.theme.colorScheme.primary
                              : Get.theme.colorScheme.tertiary,
                        ),
                        child: Text(
                          categorie.label,
                          style: TextStyle(
                            color: selectedCategores.contains(categorie)
                                ? Get.theme.colorScheme.onPrimary
                                : Get.theme.colorScheme.secondary,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            Text(
              "Results",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 24),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: coursesProvider.allCourses.length,
                itemBuilder: (context, index) {
                  final Course course = coursesProvider.allCourses[index];
                  return CourseListTile(course: course);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
