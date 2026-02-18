import 'package:get/get.dart';

class HomeController extends GetxController {
  final count = 0.obs;
  final currentTab = 0.obs;

  void increment() => count.value++;

  void changeTab(int index) {
    currentTab.value = index;
  }
}
