import 'package:course_app/components/main_view.dart';
import 'package:course_app/pages/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formkey = GlobalKey<FormState>();
  final TextEditingController emailControlller = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool paswordFieldHidden = true;
  bool hasAcceptedTerms = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: !Get.isDarkMode
          ? Get.theme.colorScheme.secondaryContainer
          : Get.theme.colorScheme.surfaceContainer,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  spacing: 18,
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Log In",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                decoration: BoxDecoration(
                  color: Get.isDarkMode
                      ? Get.theme.colorScheme.secondaryContainer
                      : Get.theme.colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Form(
                    key: formkey,
                    child: Column(
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 20,
                          children: [
                            Text("Your Email"),
                            TextFormField(
                              controller: emailControlller,
                              validator: (value) {
                                if (value == null) {
                                  return "Email can not be empty";
                                }
                                if (value.isEmpty) {
                                  return "Email can not be empty";
                                }
                                if (!GetUtils.isEmail(value)) {
                                  return "Value is not an valid email";
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                hint: Text("Your email"),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 20,
                          children: [
                            Text("Password"),
                            TextFormField(
                              controller: passwordController,
                              validator: (value) {
                                if (value == null) {
                                  return "Password can not be empty";
                                }
                                if (value.isEmpty) {
                                  return "Password can not be empty";
                                }
                                if (!value.contains(RegExp(r'[0-9]'))) {
                                  return "Password requires a number";
                                }
                                if (!value.contains(RegExp(r'[A-Z]'))) {
                                  return "Password requires a Uppercase Letter";
                                }

                                return null;
                              },
                              obscureText: paswordFieldHidden,
                              decoration: InputDecoration(
                                hint: Text("Your Password"),

                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      paswordFieldHidden = !paswordFieldHidden;
                                    });
                                  },
                                  icon: Icon(
                                    paswordFieldHidden
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 50,
                              width: double.maxFinite,
                              child: TextButton(
                                onPressed: () {
                                  final isValid =
                                      formkey.currentState?.validate() ?? false;
                                  if (isValid) {
                                    Get.to(() => MainView());
                                  }
                                },
                                child: Text("Create account"),
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  "Forgot Password?",
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.secondary,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              spacing: 12,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Don't have an account?",
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.secondary,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => Get.to(() => SignUpPage()),
                                  child: Text(
                                    "Sign up",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Get.theme.colorScheme.primary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 2,
                                    color: Get.theme.colorScheme.secondary,
                                    width: double.maxFinite,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                  ),
                                  child: Text(
                                    "Or log in with",
                                    style: TextStyle(
                                      color: Get.theme.colorScheme.secondary,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 2,
                                    color: Get.theme.colorScheme.secondary,
                                    width: double.maxFinite,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              spacing: 64,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () => Get.to(() => MainView()),
                                  child: Image.asset(
                                    "assets/illustrations/google.png",
                                    width: 48,
                                  ),
                                ),
                                InkWell(
                                  onTap: () => Get.to(() => MainView()),
                                  child: Image.asset(
                                    "assets/illustrations/facebook.png",
                                    width: 48,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
