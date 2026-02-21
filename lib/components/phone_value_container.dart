import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class PhoneValueContainer extends StatelessWidget {
  const PhoneValueContainer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Get.theme.colorScheme.secondary, width: 2),
      ),
      child: Center(child: child),
    );
  }
}
