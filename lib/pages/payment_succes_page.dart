import 'package:course_app/models/course.dart';
import 'package:course_app/pages/course_highlight_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/export.dart';

class PaymentSuccesPage extends StatefulWidget {
  const PaymentSuccesPage({super.key, required this.course});
  final Course course;
  @override
  State<PaymentSuccesPage> createState() => _PaymentSuccesPageState();
}

class _PaymentSuccesPageState extends State<PaymentSuccesPage> {
  bool showPaymentSucces = false;
  @override
  void initState() {
    super.initState();
    init();
  }

  void init() async {
    await Future.delayed(2.seconds);
    setState(() {
      showPaymentSucces = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: !showPaymentSucces
          ? Center(child: CircularProgressIndicator())
          : Column(
              spacing: 32,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/illustrations/17.png",
                  width: Get.width * .75,
                ),
                Flexible(
                  child: Text(
                    "Succesful Purchase!",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(
                  height: 60,
                  width: Get.width * .8,
                  child: TextButton(
                    onPressed: () => Get.to(
                      () => CourseHighlightPage(course: widget.course),
                    ),
                    child: Text("Start learning"),
                  ),
                ),
                Row(),
              ],
            ),
    );
  }
}
