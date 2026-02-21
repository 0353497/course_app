import 'package:course_app/components/search_filter_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CourseSearchBar extends StatelessWidget {
  const CourseSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      leading: Icon(Icons.search, color: Get.theme.colorScheme.secondary),
      hintText: "Find Course",
      hintStyle: WidgetStatePropertyAll(
        TextStyle(color: Get.theme.colorScheme.secondary),
      ),
      backgroundColor: WidgetStatePropertyAll(Get.theme.colorScheme.tertiary),
      elevation: WidgetStatePropertyAll(0),
      trailing: [
        IconButton(
          onPressed: () {
            Get.bottomSheet(SearchFilterBottomSheet());
          },
          icon: Icon(Icons.tune),
        ),
      ],
    );
  }
}
