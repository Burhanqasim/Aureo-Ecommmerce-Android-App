import 'package:get/get.dart';

class DashboardController extends GetxController {
  final currentIndex = 0.obs;

  void changeTAb(int index){
    currentIndex.value = index;
  }

}