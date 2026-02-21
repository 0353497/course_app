import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PhoneKeypad extends StatelessWidget {
  const PhoneKeypad({
    super.key,
    required this.onDigitPressed,
    required this.onBackspacePressed,
  });

  final ValueChanged<String> onDigitPressed;
  final VoidCallback onBackspacePressed;

  @override
  Widget build(BuildContext context) {
    final List<Widget> items = [];
    for (int i = 1; i <= 12; i++) {
      if (i < 10) {
        items.add(
          InkWell(
            onTap: () => onDigitPressed(i.toString()),
            child: Center(
              child: Text(
                "$i",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      }
      if (i == 10) {
        items.add(const SizedBox());
      }
      if (i == 11) {
        items.add(
          InkWell(
            onTap: () => onDigitPressed("0"),
            child: const Center(
              child: Text(
                "0",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        );
      }
      if (i == 12) {
        items.add(
          Center(
            child: IconButton(
              onPressed: onBackspacePressed,
              icon: Icon(
                Icons.backspace_outlined,
                size: 32,
                color: Get.theme.colorScheme.onSurface,
              ),
            ),
          ),
        );
      }
    }

    return GridView.count(
      crossAxisCount: 3,
      childAspectRatio: 1.5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: items,
    );
  }
}
