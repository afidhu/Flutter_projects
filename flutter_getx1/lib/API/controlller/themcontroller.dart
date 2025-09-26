import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController{

  void changeDark(){
    Get.changeTheme(ThemeData.dark());
    Get.back();
  }

  void changeWhite(){
    Get.changeTheme(ThemeData.light());
    Get.back();
  }

}