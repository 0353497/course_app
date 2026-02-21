import 'package:course_app/components/phone_keypad.dart';
import 'package:course_app/components/phone_value_container.dart';
import 'package:course_app/models/course.dart';
import 'package:course_app/pages/payment_succes_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentMethodPage extends StatefulWidget {
  const PaymentMethodPage({super.key, required this.course});
  final Course course;

  @override
  State<PaymentMethodPage> createState() => _PaymentMethodPageState();
}

class _PaymentMethodPageState extends State<PaymentMethodPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: Icon(Icons.arrow_back_ios),
        ),
        title: Text("Payment Method"),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            spacing: 12,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "My card",
                style: TextStyle(
                  color: Get.theme.colorScheme.secondary,
                  fontSize: 24,
                ),
              ),
              Image.asset("assets/illustrations/22.png", width: Get.width * .8),
            ],
          ),
          Text(
            "\$${widget.course.price.toStringAsFixed(2)}",
            style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            width: Get.width * .8,
            height: 64,
            child: TextButton(
              onPressed: () {
                Get.bottomSheet(PaymentBottomSheet(course: widget.course));
              },
              child: Text(
                "Pay now",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
            ),
          ),
          Row(),
        ],
      ),
    );
  }
}

class PaymentBottomSheet extends StatefulWidget {
  const PaymentBottomSheet({super.key, required this.course});
  final Course course;
  @override
  State<PaymentBottomSheet> createState() => _PaymentBottomSheetState();
}

class _PaymentBottomSheetState extends State<PaymentBottomSheet> {
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheet(
      onClosing: () {},
      builder: (context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              children: [
                Text(
                  "Payment Password",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                ),
                Text(
                  "please fill in your payment password",
                  style: TextStyle(
                    fontSize: 12,
                    color: Get.theme.colorScheme.secondary,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 12,
                  children: [
                    for (int i = 0; i < 6; i++)
                      PhoneValueContainer(
                        child: Text(phoneController.text.length > i ? "•" : ""),
                      ),
                  ],
                ),
                PhoneKeypad(
                  onDigitPressed: _appendDigit,
                  onBackspacePressed: _removeLastDigit,
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void _appendDigit(String digit) {
    if (phoneController.text.length >= 6) {
      Get.to(() => PaymentSuccesPage(course: widget.course));
    }
    final text = phoneController.text;
    setState(() {
      phoneController.text = "$text$digit";
      phoneController.selection = TextSelection.collapsed(
        offset: phoneController.text.length,
      );
    });
  }

  void _removeLastDigit() {
    final text = phoneController.text;
    if (text.isEmpty) return;
    setState(() {
      phoneController.text = text.substring(0, text.length - 1);
      phoneController.selection = TextSelection.collapsed(
        offset: phoneController.text.length,
      );
    });
  }
}
