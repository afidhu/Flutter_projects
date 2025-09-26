import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/viewSystem.dart';

class SystemController extends GetxController{

  RxString systemName = ''.obs;

  void viewSystem(String id){
    systemName.value =id;
    Get.to(()=>SystemView());
  }
}