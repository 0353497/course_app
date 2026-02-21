import 'package:course_app/data/categories.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SearchFilterBottomSheet extends StatefulWidget {
  const SearchFilterBottomSheet({super.key});

  @override
  State<SearchFilterBottomSheet> createState() =>
      _SearchFilterBottomSheetState();
}

class _SearchFilterBottomSheetState extends State<SearchFilterBottomSheet> {
  List<Categories> selectedCategores = [];
  RangeValues rangeValues = RangeValues(0, 200);

  RangeValues priceValue = RangeValues(0, 200);
  int selectedDuration = -1;

  //3-8 hours 8-14 hours etc
  String rangeDuration = "";
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Get.height * .7,
      child: BottomSheet(
        onClosing: () {},
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: Icon(Icons.close),
                    ),
                    Text(
                      "Search filter",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(),
                  ],
                ),
                Text(
                  "Categories",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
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
                Text(
                  "Price",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                RangeSlider(
                  divisions: 400,
                  labels: RangeLabels(
                    "\$${rangeValues.start.round()}",
                    "\$${rangeValues.end.round()}",
                  ),
                  semanticFormatterCallback: (value) {
                    return "\$${value.round()}";
                  },
                  min: 0,
                  max: 400,
                  values: rangeValues,
                  onChanged: (value) {
                    setState(() {
                      rangeValues = value;
                    });
                  },
                ),
                Text(
                  "Duration",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
                Wrap(
                  runSpacing: 12,
                  spacing: 12,
                  children: [
                    PillFilter(
                      text: "3-8 Hours",
                      onTap: () {
                        setState(() {
                          selectedDuration = 0;
                        });
                      },
                      isActive: selectedDuration == 0,
                    ),
                    PillFilter(
                      text: "8-14 Hours",
                      onTap: () {
                        setState(() {
                          selectedDuration = 1;
                        });
                      },
                      isActive: selectedDuration == 1,
                    ),
                    PillFilter(
                      text: "14-20 Hours",
                      onTap: () {
                        setState(() {
                          selectedDuration = 2;
                        });
                      },
                      isActive: selectedDuration == 2,
                    ),
                    PillFilter(
                      text: "20-24 Hours",
                      onTap: () {
                        setState(() {
                          selectedDuration = 3;
                        });
                      },
                      isActive: selectedDuration == 3,
                    ),
                    PillFilter(
                      text: "24-30 Hours",
                      onTap: () {
                        setState(() {
                          selectedDuration = 4;
                        });
                      },
                      isActive: selectedDuration == 4,
                    ),
                  ],
                ),
                Row(
                  spacing: 12,
                  children: [
                    Expanded(
                      flex: 1,
                      child: TextButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Get.theme.colorScheme.surface,
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            Get.theme.colorScheme.primary,
                          ),
                          side: WidgetStatePropertyAll(
                            BorderSide(
                              color: Get.theme.colorScheme.primary,
                              width: 1,
                            ),
                          ),
                        ),
                        onPressed: () {
                          setState(() {
                            rangeValues = RangeValues(0, 400);
                            selectedCategores = [];
                            selectedDuration = -1;
                          });
                        },
                        child: Text("Clear"),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: TextButton(
                        onPressed: () {
                          Get.back();
                        },
                        child: Text("Apply filter"),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class PillFilter extends StatelessWidget {
  const PillFilter({
    super.key,
    required this.text,
    required this.onTap,
    required this.isActive,
  });
  final String text;
  final VoidCallback onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4),
          color: isActive
              ? Get.theme.colorScheme.primary
              : Get.theme.colorScheme.tertiary,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isActive
                ? Get.theme.colorScheme.onPrimary
                : Get.theme.colorScheme.secondary,
          ),
        ),
      ),
    );
  }
}
