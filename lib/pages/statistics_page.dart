import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({super.key});

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text(
          "Statistics",
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 20),
        ),
      ),
      body: Center(
        child: TextButton(
          onPressed: () {
            Get.dialog(
              Center(
                child: Column(
                  spacing: 24,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Dialog(
                      child: Container(
                        height: Get.height * .6,
                        width: Get.width * .8,
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Get.isDarkMode
                              ? Get.theme.colorScheme.secondaryContainer
                              : Get.theme.colorScheme.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          spacing: 12,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Clocking in!",
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Good job!",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Get.theme.colorScheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: Get.height * .2,
                              child: GridView.count(
                                physics: NeverScrollableScrollPhysics(),
                                crossAxisCount: 2,
                                shrinkWrap: true,
                                childAspectRatio: 2 / 1,
                                children: [
                                  GridTileStatitic(
                                    title: "Learned today",
                                    value: 46,
                                    valueLabel: "min",
                                  ),
                                  GridTileStatitic(
                                    title: "totally hours",
                                    value: 468,
                                    valueLabel: "hours",
                                  ),
                                  GridTileStatitic(
                                    title: "total days",
                                    value: 465,
                                    valueLabel: "days",
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [Text("record this week")],
                            ),
                            Row(
                              spacing: 2,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                for (int i = 1; i <= 7; i++)
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Get.theme.colorScheme.primary,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "$i",
                                        style: TextStyle(
                                          color:
                                              Get.theme.colorScheme.onPrimary,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(
                              width: double.maxFinite,
                              height: 60,
                              child: TextButton(
                                onPressed: () => Get.back(),
                                child: Text("Share"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    IconButton.filled(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          Get.theme.colorScheme.surface,
                        ),
                        foregroundColor: WidgetStatePropertyAll(
                          Get.theme.colorScheme.onSurface,
                        ),
                      ),
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.close),
                    ),
                  ],
                ),
              ),
            );
          },
          child: Text("show dialog"),
        ),
      ),
    );
  }
}

class GridTileStatitic extends StatelessWidget {
  const GridTileStatitic({
    super.key,
    required this.title,
    required this.value,
    required this.valueLabel,
  });
  final String title;
  final int value;
  final String valueLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: Get.theme.colorScheme.secondary)),
        Row(
          children: [
            Text(
              "$value",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(
              valueLabel,
              style: TextStyle(color: Get.theme.colorScheme.secondary),
            ),
          ],
        ),
      ],
    );
  }
}
