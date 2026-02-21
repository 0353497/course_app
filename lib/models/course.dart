import 'package:course_app/data/categories.dart';
import 'package:course_app/models/lesson.dart';
import 'package:flutter/widgets.dart';

class Course {
  final String name;
  final String description;
  final String byPersonName;
  final double price;
  final Color mainColor;
  final DateTime createdAt;
  final String iconImage;
  final List<Categories> categories;
  final List<Lesson> lessons;
  final int followers;
  Duration get duration =>
      lessons.fold(Duration.zero, (sum, lesson) => sum + lesson.duration);

  Course({
    required this.name,
    required this.description,
    required this.byPersonName,
    required this.price,
    required this.createdAt,
    required this.iconImage,
    required this.categories,
    required this.lessons,
    this.mainColor = const Color(0xffCEECFE),
    this.followers = 0,
  });
}
