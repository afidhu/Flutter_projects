import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_flutter/qr_flutter.dart';

class CreateQr extends StatefulWidget {
  const CreateQr({super.key});

  @override
  State<CreateQr> createState() => _CreateQrState();
}

class _CreateQrState extends State<CreateQr> {

  TextEditingController controllerUrl=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [

                if(controllerUrl.text.isNotEmpty)
                    QrImageView(
                      data: controllerUrl.text,
                      version: QrVersions.auto,
                      size: 200.0,
                    ),
                SizedBox(height: 10,),
                
                Container(
                  margin: EdgeInsets.all(20),

                  child: TextField(
                    controller: controllerUrl ,
                    decoration:InputDecoration (
                      hintText: 'enter Url',
                        border: OutlineInputBorder(
                            borderRadius:BorderRadius.circular(20),

                        )
                    ),
                  ),
                ),
                ElevatedButton(
                    onPressed: (){
                      setState(() {

                      });
                    },
                    child: Text('Generate QR Code')
                )
              ],
            ),
          ),
        ),
      ),
    );;
  }
}
