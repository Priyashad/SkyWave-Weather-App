import 'package:get/get.dart';

class BottomNavbarController extends GetxController {
  var pageIndex = 0.obs;

  void changePageIndex(int index) {
    pageIndex.value = index;
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
