import 'package:course_app/components/welcome_tabs.dart';
import 'package:course_app/pages/login_page.dart';
import 'package:course_app/pages/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  late final PageController controller;
  int selectedPage = 0;

  void _goToPage(int page) {
    controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeIn,
    );
    setState(() {
      selectedPage = page;
    });
  }

  void _skipToLastPage() {
    _goToPage(2);
  }

  @override
  void initState() {
    controller = PageController(initialPage: selectedPage);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: PageView(
            controller: controller,
            onPageChanged: (value) {
              setState(() {
                selectedPage = value;
              });
            },
            children: [page1(), page2(), page3()],
          ),
        ),
      ),
    );
  }

  Column page1() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _skipRow(),
        Image.asset("assets/illustrations/4.png", width: Get.width * .75),
        Text(
          "Numerouse free trial \n courses",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          "Free courses for you to \n find you way to learning",
          style: TextStyle(
            fontSize: 20,
            color: Get.theme.colorScheme.secondary,
          ),
          textAlign: TextAlign.center,
        ),
        welcomeTabs(),
      ],
    );
  }

  Row welcomeTabs() {
    return Row(
      spacing: 12,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        WelcomeTabs(
          selectedPage: selectedPage,
          onTap: () {
            _goToPage(0);
          },
          index: 0,
        ),
        WelcomeTabs(
          selectedPage: selectedPage,
          onTap: () {
            _goToPage(1);
          },
          index: 1,
        ),
        WelcomeTabs(
          selectedPage: selectedPage,
          onTap: () {
            _goToPage(2);
          },
          index: 2,
        ),
      ],
    );
  }

  Column page2() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _skipRow(),
        Image.asset("assets/illustrations/5.png", width: Get.width * .75),
        Text(
          "Quick and easy \n learning",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          "Easy and fast learning \n at any time to help you \n improve various skills",
          style: TextStyle(
            fontSize: 20,
            color: Get.theme.colorScheme.secondary,
          ),
          textAlign: TextAlign.center,
        ),
        welcomeTabs(),
      ],
    );
  }

  Column page3() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _skipRow(),
        Image.asset("assets/illustrations/3.png", width: Get.width * .75),
        Text(
          "Create your own study plan",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          "Study according to the \n. study plan, make study \n more motivated",
          style: TextStyle(
            fontSize: 20,
            color: Get.theme.colorScheme.secondary,
          ),
          textAlign: TextAlign.center,
        ),
        welcomeTabs(),
        Row(
          spacing: 24,
          children: [
            Expanded(
              child: SizedBox(
                height: 50,
                child: TextButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      Get.theme.colorScheme.primary,
                    ),
                    foregroundColor: WidgetStatePropertyAll(
                      Get.theme.colorScheme.onPrimary,
                    ),
                  ),
                  onPressed: () => Get.to(() => SignUpPage()),
                  child: Text("Sign up"),
                ),
              ),
            ),
            Expanded(
              child: SizedBox(
                height: 50,
                child: TextButton(
                  style: ButtonStyle(
                    side: WidgetStatePropertyAll(
                      BorderSide(color: Get.theme.primaryColor),
                    ),
                    backgroundColor: WidgetStatePropertyAll(
                      Get.theme.colorScheme.onPrimary,
                    ),
                    foregroundColor: WidgetStatePropertyAll(
                      Get.theme.primaryColor,
                    ),
                  ),
                  onPressed: () => Get.to(() => LoginPage()),
                  child: Text(
                    "Log in",
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Row _skipRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [GestureDetector(onTap: _skipToLastPage, child: Text("Skip"))],
    );
  }
}
