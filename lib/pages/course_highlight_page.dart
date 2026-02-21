import 'dart:math';

import 'package:course_app/components/main_view.dart';
import 'package:course_app/models/course.dart';
import 'package:course_app/models/lesson.dart';
import 'package:course_app/pages/payment_method_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CourseHighlightPage extends StatefulWidget {
  const CourseHighlightPage({super.key, required this.course});
  final Course course;
  @override
  State<CourseHighlightPage> createState() => _CourseHighlightPageState();
}

class _CourseHighlightPageState extends State<CourseHighlightPage> {
  Lesson? selectedLesson;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.course.mainColor,
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0.0),
              child: Stack(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(
                      "assets/illustrations/14.png",
                      width: Get.width * .5,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Image.asset(
                      widget.course.iconImage,
                      width: Get.width * .5,
                      fit: BoxFit.cover,
                    ),
                  ),
                  if (selectedLesson != null)
                    Positioned.fill(
                      child: Transform.scale(
                        scaleY: 1.2,
                        child: Container(color: Colors.black45),
                      ),
                    ),
                  if (selectedLesson != null)
                    Center(
                      child: IconButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Colors.white54,
                          ),
                        ),
                        onPressed: () {},
                        icon: Icon(Icons.pause, color: Colors.white),
                      ),
                    ),
                  if (selectedLesson != null)
                    Positioned(
                      height: 80,
                      left: 0,
                      bottom: 0,
                      right: 0,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Slider(
                            activeColor: Color(0xffFF6905),
                            inactiveColor: Colors.white,
                            value:
                                selectedLesson!.progress.inSeconds /
                                selectedLesson!.duration.inSeconds,
                            onChanged: (value) {},
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${(selectedLesson!.progress.inMinutes.toString().padLeft(2, "0"))}:${(selectedLesson!.progress.inSeconds % 60).toString().padLeft(2, "0")}",
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                "${(selectedLesson!.duration.inMinutes.toString().padLeft(2, "0"))}:${(selectedLesson!.duration.inSeconds % 60).toString().padLeft(2, "0")}",
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                  Align(
                    alignment: Alignment(-1, -.7),
                    child: Column(
                      spacing: 12,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            if (selectedLesson == null) {
                              Get.to(() => MainView());
                            } else {
                              setState(() {
                                selectedLesson = null;
                              });
                            }
                          },
                          icon: Icon(
                            Icons.arrow_back_ios,
                            color: selectedLesson == null ? null : Colors.white,
                          ),
                        ),
                        if (selectedLesson == null)
                          ClipPath(
                            clipper: BestsellerClipper(),
                            child: Container(
                              color: Color(0xffffd301),
                              width: 128,
                              height: 32,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "   BESTSELLER",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (selectedLesson == null)
                          Text(
                            widget.course.name,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                              color: Colors.black,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                color: Get.theme.colorScheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          spacing: 12,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  widget.course.name,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "\$${widget.course.price}",
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.primary,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              "${widget.course.duration.inHours}h ${widget.course.duration.inMinutes % 60}min • ${widget.course.lessons.length} Lessons",
                              style: TextStyle(
                                color: Get.theme.colorScheme.secondary,
                              ),
                            ),
                            Text(
                              "About this course",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              widget.course.description,
                              style: TextStyle(
                                color: Get.theme.colorScheme.secondary,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                  onPressed: () {},
                                  icon: Transform.rotate(
                                    angle: pi * 1.5,
                                    child: Icon(Icons.arrow_back_ios),
                                  ),
                                ),
                              ],
                            ),
                            ...List.generate(widget.course.lessons.length, (
                              index,
                            ) {
                              final Lesson lesson =
                                  widget.course.lessons[index];
                              return LessonListTile(
                                lesson: lesson,
                                index: index,
                                onTap: (selectedLessonValue) {
                                  setState(() {
                                    selectedLesson = selectedLessonValue;
                                  });
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Get.theme.colorScheme.surface,
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, -8),
                          blurRadius: 5,
                          spreadRadius: 2,
                          color: Get.theme.colorScheme.secondary.withAlpha(125),
                        ),
                      ],
                    ),
                    child: Row(
                      spacing: 12,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: TextButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                Color(0xffffebf0),
                              ),
                              foregroundColor: WidgetStatePropertyAll(
                                Color(0xffFF6905),
                              ),
                            ),
                            onPressed: () {},
                            child: Icon(Icons.star_outline),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: TextButton(
                            onPressed: () => Get.to(
                              () => PaymentMethodPage(course: widget.course),
                            ),
                            child: Text("Buy now"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LessonListTile extends StatelessWidget {
  const LessonListTile({
    super.key,
    required this.lesson,
    required this.index,
    required this.onTap,
  });
  final int index;
  final Lesson lesson;
  final ValueChanged<Lesson> onTap;

  @override
  Widget build(BuildContext context) {
    Color caclColor(Lesson lesson) {
      if (lesson.isFavorite) return Color(0xffff6905);
      if (lesson.hasWatched) return Get.theme.colorScheme.primary;
      return Get.theme.colorScheme.secondary;
    }

    return ListTile(
      onTap: lesson.isLocked ? null : () => onTap(lesson),
      leading: Text(
        index.toString().padLeft(2, "0"),
        style: TextStyle(
          fontWeight: FontWeight.w900,
          color: Get.theme.colorScheme.secondary,
          fontSize: 24,
        ),
      ),
      title: Text(lesson.name),
      subtitle: Row(
        spacing: 12,
        children: [
          Text(
            "${lesson.duration.inMinutes}:${(lesson.duration.inSeconds % 60).toString().padLeft(2, "0")} mins",
            style: TextStyle(color: caclColor(lesson)),
          ),
          if (lesson.hasWatched)
            Icon(Icons.check_circle, color: caclColor(lesson)),
        ],
      ),
      trailing: Stack(
        alignment: Alignment.center,
        children: [
          IconButton.filled(
            onPressed: lesson.isLocked ? null : () => onTap(lesson),
            icon: Icon(
              lesson.isLocked ? Icons.lock : Icons.play_arrow,
              color: Get.theme.colorScheme.onPrimary,
            ),
          ),
          if (!lesson.hasWatched)
            CircularProgressIndicator(
              color: Color(0xffFF6905),
              value: lesson.progress.inSeconds / lesson.duration.inSeconds,
            ),
        ],
      ),
    );
  }
}

class BestsellerClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    double pointWidth = 24;
    path.moveTo(0, 0);
    path.lineTo(size.width - pointWidth, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width - pointWidth, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
