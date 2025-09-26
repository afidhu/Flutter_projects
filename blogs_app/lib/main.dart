import 'package:blogs_app/sharepreferences/storedata_read.dart';
import 'package:blogs_app/views/fileupload.dart';
import 'package:blogs_app/views/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'QR_SCanner/create_read.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home:HomeScreen(),
      // home: FileUpload(),
      // home: SharePreference(),
      home: CreateReadQr(),

    );
  }
}
