import 'package:get/get.dart';

class UserProvider extends GetxController {
  final name = "".obs;
  void setName(String newName) {
    name.value = newName;
  }
}
