import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Mac_imei/getMac_Imei.dart';
import 'Scan_Qr_code.dart';
import 'createQr.dart';


class CreateReadQr extends StatefulWidget {
  const CreateReadQr({super.key});

  @override
  State<CreateReadQr> createState() => _CreateReadQrState();
}

class _CreateReadQrState extends State<CreateReadQr> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(

              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(Colors.green)
              ),
                onPressed: (){
              Get.to(()=>ScanQrCode());
                },
                child: Text('Scan Qr code')
            ),
            ElevatedButton(

                style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.pinkAccent)
                ),
                onPressed: (){
                 Get.to(()=>CreateQr());
                },
                child: Text('Create Qr code')
            ),
            ElevatedButton(

                style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.deepOrange)
                ),
                onPressed: (){
                  Get.to(()=>GetMac_ImeiAddress());
                },
                child: Text('Get MAC && IMEI')
            ),


          ],
        ),
      ),
    );
  }
}
