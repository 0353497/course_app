import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class HomepageProgressContainer extends StatelessWidget {
  const HomepageProgressContainer({
    super.key,
    required this.progress,
    this.showMyCourses = true,
  });
  final double progress;
  final bool showMyCourses;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 120,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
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
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Learned today",
                style: TextStyle(color: Get.theme.colorScheme.secondary),
              ),
              if (showMyCourses)
                Text(
                  "My courses",
                  style: TextStyle(color: Get.theme.colorScheme.primary),
                ),
            ],
          ),
          Row(
            children: [
              Text(
                "46min",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text(
                "/ 60min",
                style: TextStyle(color: Get.theme.colorScheme.secondary),
              ),
            ],
          ),
          Stack(
            children: [
              Container(
                width: double.maxFinite,
                height: 10,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Get.theme.colorScheme.tertiary,
                ),
              ),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Container(
                    width: constraints.maxWidth * progress,
                    height: 10,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: const [Colors.white, Color(0xffff570f)],
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
