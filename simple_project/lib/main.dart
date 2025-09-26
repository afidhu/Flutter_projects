import 'package:flutter/material.dart';

import 'callbackHandle/displayScreen.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('Simple project'),
          centerTitle: true,
        ),
      // body: TextInputWidget(),
        body: MyDisplayScreen(),
      ),
    ) ;
  }
}


//
// class TextInputWidget extends StatefulWidget {
//   const TextInputWidget({super.key});
//
//   @override
//   State<TextInputWidget> createState() => _TextInputWidgetState();
// }
//
// class _TextInputWidgetState extends State<TextInputWidget> {
//
//
//   final myController= TextEditingController();
//
//   String name='';
//
//  void changeMyText(val){
//     setState(() {
//       name =val;
//     });
//   }
// void _sendData(){
//    myController.clear();
// }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Container(
//           // color: Colors.amber,
//           width:300,
//           height: 80,
//           margin: EdgeInsets.all(20),
//           decoration: BoxDecoration(
//               color: Colors.grey,
//             borderRadius: BorderRadius.circular(10)
//
//           ),
//           child: TextField(
//             controller: myController,
//             // onChanged: (text)=>setState(() {
//             //   name =text;
//             // }),
//             onChanged: (text)=>changeMyText(text),
//             decoration: InputDecoration(
//               prefix: Icon(Icons.message),
//                   labelText: 'Enter ',
//
//               suffix: IconButton(
//                   onPressed:_sendData,
//
//                   icon: Icon(Icons.send),
//                 splashColor: Colors.blue,
//                 color: Colors.blue,
//               ),
//             ),
//           ),
//         ),Text('hello: $name'),
//
//
//         ElevatedButton(
//             onPressed: (){
//               showDialog(context: context,
//                   builder: (context)=>AlertDialog(
//                     actions: [
//
//                       Container(
//                         width: 300,
//                         height: 100,
//                         margin: EdgeInsets.all(20),
//                         decoration: BoxDecoration(
//                           color: Colors.black87,
//                           borderRadius:BorderRadius.circular(20)
//                         ),
//                         child: Center(child: Text('Welcome : $name',
//                           style: TextStyle(color: Colors.white70),
//                         ),),
//                       ),
//
//
//                       TextButton(
//                           onPressed: (){
//                             Navigator.pop(context);
//                           },
//                           child: Text('Close')
//                       )
//                     ],
//                   )
//               );
//             },
//             child: Text('Click me')
//         )
//       ],
//     );
//   }
// }
