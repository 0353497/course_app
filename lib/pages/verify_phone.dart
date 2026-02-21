import 'package:course_app/components/main_view.dart';
import 'package:course_app/components/phone_keypad.dart';
import 'package:course_app/components/phone_value_container.dart';
import 'package:course_app/pages/sign_up_page.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class VerifyPhone extends StatefulWidget {
  const VerifyPhone({super.key, required this.number});
  final String number;

  @override
  State<VerifyPhone> createState() => _VerifyPhoneState();
}

class _VerifyPhoneState extends State<VerifyPhone> {
  final TextEditingController phoneController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Get.isDarkMode
          ? Get.theme.colorScheme.secondaryContainer
          : Get.theme.colorScheme.surfaceContainer,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Get.to(() => SignUpPage()),
          icon: Icon(Icons.close),
        ),
        centerTitle: true,
        title: Text("Verify Phone"),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: .0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      "Code is sent to ${widget.number}",
                      style: TextStyle(
                        color: Get.theme.colorScheme.secondary,
                        fontSize: 20,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 24,
                      children: [
                        for (int i = 0; i < 4; i++)
                          PhoneValueContainer(
                            child: Text(
                              i < phoneController.text.length
                                  ? phoneController.text[i]
                                  : '',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 12,
                      children: [
                        Text("Didn't recieve code?"),
                        Text(
                          "Request again",
                          style: TextStyle(
                            color: Get.theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      child: TextButton(
                        style: ButtonStyle(
                          padding: WidgetStatePropertyAll(
                            EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                          ),
                        ),
                        onPressed: () {
                          Get.dialog(
                            barrierDismissible: false,
                            SizedBox(
                              child: Dialog(
                                backgroundColor: Get.isDarkMode
                                    ? Get.theme.colorScheme.secondaryContainer
                                    : Get.theme.colorScheme.surfaceContainer,
                                child: SizedBox(
                                  width: Get.width - 50,
                                  height: Get.height / 2.5,
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        Icon(
                                          Icons.check_circle,
                                          color: Get.theme.colorScheme.primary,
                                          size: 128,
                                        ),
                                        Text(
                                          "Succes",
                                          style: TextStyle(
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          "Congratulations, you have \n completed your registration!",
                                          style: TextStyle(
                                            color:
                                                Get.theme.colorScheme.secondary,
                                          ),
                                        ),
                                        SizedBox(
                                          height: 60,
                                          width: double.maxFinite,
                                          child: TextButton(
                                            onPressed: () =>
                                                Get.to(() => MainView()),
                                            child: Text("Done"),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        child: Text(
                          "Verify and Create Account",
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PhoneKeypad(
                  onDigitPressed: _appendDigit,
                  onBackspacePressed: _removeLastDigit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _appendDigit(String digit) {
    final text = phoneController.text;
    phoneController.text = "$text$digit";
    phoneController.selection = TextSelection.collapsed(
      offset: phoneController.text.length,
    );
    setState(() {});
  }

  void _removeLastDigit() {
    final text = phoneController.text;
    if (text.isEmpty) return;
    phoneController.text = text.substring(0, text.length - 1);
    phoneController.selection = TextSelection.collapsed(
      offset: phoneController.text.length,
    );
    setState(() {});
  }
}
