import 'package:course_app/models/course.dart';
import 'package:course_app/pages/course_highlight_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CourseListTile extends StatelessWidget {
  const CourseListTile({super.key, required this.course, this.spacing = 24});
  final double spacing;
  final Course course;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            Get.to(() => CourseHighlightPage(course: course));
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Get.theme.colorScheme.surface,
              boxShadow: [
                BoxShadow(
                  color: Get.theme.colorScheme.secondary,
                  offset: Offset(0, 6),
                  blurRadius: 2,
                ),
              ],
            ),
            child: ListTile(
              visualDensity: VisualDensity.comfortable,
              leading: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: course.mainColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(course.iconImage),
              ),
              title: Text(course.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    spacing: 12,
                    children: [Icon(Icons.person), Text(course.byPersonName)],
                  ),
                  Row(
                    spacing: 12,
                    children: [
                      Text(
                        "\$${course.price}",
                        style: TextStyle(
                          color: Get.theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: Color(0xffFFEBF0),
                        ),
                        child: Text(
                          "${course.duration.inHours} hours",
                          style: TextStyle(color: Color(0xffFF6905)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 24),
      ],
    );
  }
}
