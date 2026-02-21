import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FilterCourseButton extends StatelessWidget {
  const FilterCourseButton({
    super.key,
    required this.selectedFilter,
    required this.onChangedFilter,
    required this.index,
    required this.filter,
  });
  final String selectedFilter;
  final ValueChanged<String> onChangedFilter;
  final int index;
  final String filter;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChangedFilter.call(filter),
      child: AnimatedContainer(
        width: 64,
        height: 24,
        duration: 100.milliseconds,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: selectedFilter == filter
              ? Get.theme.colorScheme.primary
              : Colors.transparent,
        ),
        child: Center(
          child: Text(
            filter,
            style: TextStyle(
              color: selectedFilter == filter
                  ? Get.theme.colorScheme.onPrimary
                  : Get.theme.colorScheme.secondary,
            ),
          ),
        ),
      ),
    );
  }
}
