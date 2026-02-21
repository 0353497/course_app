import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeTabs extends StatelessWidget {
  const WelcomeTabs({
    super.key,
    required this.selectedPage,
    required this.onTap,
    required this.index,
  });

  final int selectedPage;
  final VoidCallback onTap;
  final int index;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 500.milliseconds,
        height: 8,
        width: selectedPage == index ? 48 : 24,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: selectedPage == index
              ? Get.theme.colorScheme.primary
              : Get.theme.colorScheme.tertiary,
        ),
      ),
    );
  }
}
