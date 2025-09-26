import 'package:flutter/material.dart';
import 'package:list_other/modal/animals.dart';

class MyDialog extends StatelessWidget {
  MyDialog({super.key});

  final List <MyAnimal>  AllAnimal =<MyAnimal>[
    MyAnimal(name: 'dog', age: 3, description: 'from Tanga'),
    MyAnimal(name: 'lion', age: 3, description: 'from Mor'),
    MyAnimal(name: 'frog', age: 3, description: 'from Mb'),
    MyAnimal(name: 'aut', age: 3, description: 'from Kilo'),


  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Dialog Scree'),
        centerTitle: true,
      ),
      body: ListView.builder(
         itemCount: AllAnimal.length,
          itemBuilder:_widgetListAnimal
      ),
    );
  }
  ////////////You can do like this
  
  Widget _widgetListAnimal(BuildContext context, int index){
    return GestureDetector(
      onTap: (){
        showDialog(
            context: context,
            builder: (context)=>AlertDialog(
              actions: [

                Container(
                  color: Colors.green,
                  margin: EdgeInsets.all(20.3),
                  width: 200,
                  height: 50,
                  child: Text('Hello data'),
                ),

                 TextButton(
                     onPressed: (){
                       Navigator.of(context).pop();
                       },
                       child: Text('Close')
                 ),
              ],

            )
        );
      },
      
      child: Container(
        padding: EdgeInsets.all(10),
        width: 200,
        height: 60,
        child: Row(

          children: [
            CircleAvatar(
              child: Icon(Icons.flag_circle, size: 40,),
            ),
            SizedBox(width: 10,),
            Text(AllAnimal[index].name)

          ],

        ),

      ),
    );
  }
  
}
