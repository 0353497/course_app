import 'package:course_app/data/categories.dart';
import 'package:course_app/data/courses_data.dart';
import 'package:course_app/models/course.dart';
import 'package:get/get.dart';

class CoursesProvider extends GetxController {
  final RxList<Course> _courses = coursesData.obs;

  List<Course> get allCourses => _courses;

  List<String> get categories {
    final categorySet = <String>{'All'};

    for (final course in _courses) {
      final values = course.categories;
      categorySet.addAll(values.map((category) => category.label));
    }

    return categorySet.toList();
  }

  List<Course> coursesByCategory(String category) {
    if (category.toLowerCase() == 'all') {
      return allCourses;
    }

    return _courses
        .where(
          (course) => course.categories.any(
            (item) => item.label.toLowerCase() == category.toLowerCase(),
          ),
        )
        .toList();
  }

  List<Course> searchCourses(String query) {
    final normalized = query.trim().toLowerCase();

    if (normalized.isEmpty) {
      return allCourses;
    }

    return _courses.where((course) {
      final inName = course.name.toLowerCase().contains(normalized);
      final inDescription = course.description.toLowerCase().contains(
        normalized,
      );
      final inAuthor = course.byPersonName.toLowerCase().contains(normalized);
      final inCategory = course.categories.any(
        (category) => category.label.toLowerCase().contains(normalized),
      );

      return inName || inDescription || inAuthor || inCategory;
    }).toList();
  }
}
