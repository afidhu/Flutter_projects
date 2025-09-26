import 'package:flutter/material.dart';
import 'package:flutter_everythings/views/Leassons/getx_router.dart';
import 'package:flutter_everythings/views/Leassons/getxstorage.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_storage/get_storage.dart';

// Future<void> myStorage()async{
//   await GetStorage.init();
//
// }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Flutter EveryThings'),
         centerTitle: true,
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              MaterialButton(
                textColor: Colors.white,
                  color: Colors.deepOrange,
                  onPressed: () async {
                  // Get.off(GetxRouter1());//This enable you to go without come back
                  //
                    Get.to(()=>GetxRouter1(),
                      // fullscreenDialog: true,
                      curve: Curves.bounceInOut,
                      transition: Transition.zoom,
                      duration: Duration(seconds: 1),

                    );

                 // var data = await   Get.to(GetxRouter1());
                 // print('data is $data');
                  },
                child: Text('Router'),
              ),

              MaterialButton(
                color: Colors.green,
                  onPressed: (){
                  Get.to(GetxStorage());
                  },
                child: Text('GetStorage'),
              )

            ],
          ),
        ),
      ),
    );
  }
}
