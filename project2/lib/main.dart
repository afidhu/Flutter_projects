import 'package:flutter/material.dart';
import 'package:project2/MyButton.dart';
import 'package:project2/MyEleventButton.dart';

void main(){
  runApp(MyApp());
}
// class Myapp extends StatefulWidget {
//   const Myapp({super.key});
//
//   @override
//   State<Myapp> createState() => _MyappState();
// }
//
// class _MyappState extends State<Myapp> {
//
//   String topic='Demo';
//
//   mycallback(Mytopic ){
//     setState(() {
//       topic=Mytopic;
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Home'),
//           backgroundColor: Colors.blue,
//         ),
//         body:Column(
//           // mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             Container(
//               width: 250,
//               height: 50,
//               margin: EdgeInsets.fromLTRB(31, 11, 11, 11),
//               decoration: BoxDecoration(
//                 color: Colors.indigo,
//                 borderRadius: BorderRadius.circular(20)
//
//               ),
//               child: Center(
//                 child: Text('we are here'+topic,
//                     style: TextStyle(
//                       color: Colors.white,
//
//                     ),
//               )
//               ),
//             ),
//             AllButton(topic: 'topic1', callbackFunction:mycallback),
//             AllButton(topic: 'topic2', callbackFunction:mycallback),
//             AllButton(topic: 'topic3', callbackFunction:mycallback)
//           ],
//         ) ,
//       ),
//     );
//   }
// }
//


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Homepage(),
    );
  }
}






class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  String btn ='1';


  callbackFunction(val){
    setState(() {
      btn =val;
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Text('Home page'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            // color: Colors.green,
            width: 250,
            margin: EdgeInsets.fromLTRB(10, 10, 10, 10),
            decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(10)
            ),
            child: Center(
              child: Text('This is button '+btn,
                style: TextStyle(
                    color: Colors.white
                ),
              ),
            ),
          ),

          Container(
              width: 900,
              height: 70,
              // color: Colors.black,
              decoration: BoxDecoration(
                  color: Colors.black38,
                  borderRadius: BorderRadius.circular(20.3)
              ),
              child: Button2(MyAllBtn2: callbackFunction,)
              

          )
        ],
      ),

    );
  }
}
