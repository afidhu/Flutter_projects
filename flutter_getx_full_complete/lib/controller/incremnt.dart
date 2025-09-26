import 'package:get/get.dart';

class   MyIncrementController extends GetxController{

  RxInt number =0.obs;

  void increment (){
    number++;
  }
}