import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
class Tu1 extends StatefulWidget {
  const Tu1({super.key});

  @override
  State<Tu1> createState() => _Tu1State();
}

class _Tu1State extends State<Tu1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Snackbar'),
      ),
      body: Center(
        child: Column(
          children: [
            MaterialButton(
                onPressed: (){
                  Get.snackbar('ok', "welcome", backgroundColor: Colors.black87, colorText: Colors.white,
                    forwardAnimationCurve: Curves.bounceInOut,
                  );
                },
              color: Colors.purple,
              child: Text('snackbar1'),
            ),
            MaterialButton(
              color: Colors.black87,
                onPressed: (){
                  Get.snackbar('ok', "welcome", backgroundColor: Colors.black87, colorText: Colors.white,
                      snackPosition: SnackPosition.BOTTOM,
                    titleText: Text('data',style: TextStyle(color: Colors.white)),
                    messageText: Text('OK FINE', style: TextStyle(color: Colors.white)),
                    // animationDuration: Duration(microseconds: 200),
                    duration: Duration(milliseconds: 1000),
                    borderRadius: 30,
                     // maxWidth: 100,
                    backgroundGradient: LinearGradient(
                        colors: [Colors.red, Colors.blue, Colors.green],
                    ),
                    borderColor: Colors.purple,
                    borderWidth: 4,
                    isDismissible: true,
                    // dismissDirection: DismissDirection.horizontal,
                    // forwardAnimationCurve: Curves.bounceInOut,
                    onTap: (val){
                    print("hellow $val");
                    },
                    mainButton: TextButton(
                        onPressed: (){},
                        child: Text('ok', style: TextStyle(color: Colors.white),),
                    ),
                    showProgressIndicator: true,
                      padding: EdgeInsets.all(20),
                      margin: EdgeInsets.all(20),
                    // userInputForm: Form(
                    //     child: Column(
                    //       children: [
                    //         TextField()
                    //       ],
                    //     )
                    // )
                  );
                },
              child:Text('Snackbar2', style: TextStyle(color: Colors.white),),
            )
          ],
        ),
      ),
    );
  }
}
