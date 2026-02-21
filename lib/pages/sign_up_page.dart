import 'package:course_app/pages/continue_with_phone.dart';
import 'package:course_app/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:get/route_manager.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final formkey = GlobalKey<FormState>();
  final TextEditingController emailControlller = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool paswordFieldHidden = true;
  bool hasAcceptedTerms = false;
  @override
  void initState() {
    super.initState();
  }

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
                      "Sign up",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Enter you details below & free sign up",
                      style: TextStyle(color: Get.theme.colorScheme.secondary),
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
                                    Get.to(() => ContinueWithPhone());
                                  }
                                },
                                child: Text("Create account"),
                              ),
                            ),
                            FormField<bool>(
                              validator: (value) {
                                if (value == null) {
                                  return "Terms need to be aceppted";
                                }
                                if (!value) {
                                  return "Terms need to be aceppted";
                                }
                                return null;
                              },
                              builder: (FormFieldState<bool> state) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      spacing: 12,
                                      children: [
                                        Checkbox(
                                          value: hasAcceptedTerms,
                                          onChanged: (value) {
                                            setState(() {
                                              hasAcceptedTerms = value ?? false;
                                            });
                                            state.didChange(value);
                                          },
                                        ),
                                        Flexible(
                                          child: Text(
                                            "By creating an account you have to agree with our terms & conditions.",
                                            style: TextStyle(
                                              color: Get
                                                  .theme
                                                  .colorScheme
                                                  .secondary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (state.hasError)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8.0,
                                        ),
                                        child: Text(
                                          state.errorText ?? "",
                                          style: TextStyle(
                                            color: Get.theme.colorScheme.error,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                            Row(
                              spacing: 12,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Already have an account?",
                                  style: TextStyle(
                                    color: Get.theme.colorScheme.secondary,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => Get.to(() => LoginPage()),
                                  child: Text(
                                    "Log in",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Get.theme.colorScheme.primary,
                                      decoration: TextDecoration.underline,
                                      decorationColor:
                                          Get.theme.colorScheme.primary,
                                    ),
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
