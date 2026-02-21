import 'package:course_app/components/phone_keypad.dart';
import 'package:course_app/pages/verify_phone.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ContinueWithPhone extends StatefulWidget {
  const ContinueWithPhone({super.key});

  @override
  State<ContinueWithPhone> createState() => _ContinueWithPhoneState();
}

class _ContinueWithPhoneState extends State<ContinueWithPhone> {
  final TextEditingController phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text("Continue with phone"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 1,
            child: Image.asset(
              "assets/illustrations/7.png",
              width: Get.width / 3,
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: Get.isDarkMode
                    ? Get.theme.colorScheme.secondaryContainer
                    : Get.theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Enter your phone number",
                      style: TextStyle(color: Get.theme.colorScheme.secondary),
                    ),
                    Form(
                      key: formKey,
                      child: TextFormField(
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        controller: phoneController,
                        validator: (value) {
                          if (value == null) return "mag niet null zijn";
                          if (value.isEmpty) return "mag niet null zijn";
                          if (!GetUtils.isPhoneNumber(value)) {
                            return "is geen valide nummer";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          prefix: Text(
                            "+",
                            style: TextStyle(
                              color: Get.theme.colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          suffixIcon: SizedBox(
                            width: 100,
                            height: 55,
                            child: TextButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                  Get.theme.colorScheme.primary,
                                ),
                              ),
                              onPressed: () {
                                final isvalid =
                                    formKey.currentState?.validate() ?? false;
                                if (isvalid) {
                                  Get.to(
                                    () => VerifyPhone(
                                      number: phoneController.value.text,
                                    ),
                                  );
                                }
                              },
                              child: Text("Continue"),
                            ),
                          ),
                        ),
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
          ),
        ],
      ),
    );
  }

  void _appendDigit(String digit) {
    final text = phoneController.text;
    phoneController.text = "$text$digit";
    phoneController.selection = TextSelection.collapsed(
      offset: phoneController.text.length,
    );
  }

  void _removeLastDigit() {
    final text = phoneController.text;
    if (text.isEmpty) return;
    phoneController.text = text.substring(0, text.length - 1);
    phoneController.selection = TextSelection.collapsed(
      offset: phoneController.text.length,
    );
  }
}
