import 'package:flutter/material.dart';
import 'dart:async';

import 'package:mobile_device_identifier/mobile_device_identifier.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:device_info_plus/device_info_plus.dart';



class GetMac_ImeiAddress extends StatefulWidget {
  const GetMac_ImeiAddress({super.key});

  @override
  State<GetMac_ImeiAddress> createState() => _GetMac_ImeiAddressState();
}

class _GetMac_ImeiAddressState extends State<GetMac_ImeiAddress> {


  @override
  void initState() {
    super.initState();
    getAllDeviceInfo();

  }

  String device_name ='';
  String device_Unique_Id ='';
  String device_manufature='';

  Future<void> getAllDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    print('Running on ${androidInfo.device}');  // e.g. a05
    print('Device manufacture is: ${androidInfo.manufacturer}');

    final mobileDeviceIdentifier = await MobileDeviceIdentifier().getDeviceId();
    print('Device Id:  $mobileDeviceIdentifier');

    setState(() {
      device_name=androidInfo.device;
      device_Unique_Id =mobileDeviceIdentifier!;
      device_manufature =androidInfo.manufacturer;
    });

  }







  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Device NAme is :$device_name'),
            Text('Device manufacture is :$device_manufature'),
            Text('Device Unique ID is :$device_Unique_Id')
          ],
        ),
      ),
    );
  }
}


