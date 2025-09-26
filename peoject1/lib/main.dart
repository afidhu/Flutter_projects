// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
//   ////////////HERE HANDLE ERR  /////////////
//   ErrorWidget.builder = (FlutterErrorDetails details) {
//     return Container(
//       alignment: Alignment(2, 2),
//       child: Text(
//         'error At: ${details.exception}',
//         style: TextStyle(color: Colors.red),
//       ),
//     );
//   };
// }
//
// ///////////////////LAST HANDLE ERROR/
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text("Title here"),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.only(
//               bottomRight: Radius.circular(20),
//               bottomLeft: Radius.circular(20),
//             ),
//           ),
//           actions: [
//             IconButton(
//               onPressed: () {},
//               icon: Icon(Icons.person_add_alt, size: 29, color: Colors.white),
//             ),
//           ],
//
//           backgroundColor: Colors.blue,
//         ),
//         drawer: Drawer(
//           child: ListView(
//             children: [
//               DrawerHeader(
//                 decoration: BoxDecoration(color: Colors.redAccent),
//                 child: Text('drawer 1'),
//               ),
//               ListTile(title: Text("item 1"), onTap: () {}),
//               ListTile(title: Text("item 2")),
//             ],
//           ),
//         ),
        //        //
        //        //   body: Container(
        //        //     width: 500,
        //        //       height: 600,
        //        //     color: Colors.green[456],
        //        //
        //        //     child: Center(
        //        //       child: Card(
        //        //         color: Colors.yellow,
        //        //         elevation: 39,
        //        //         margin: EdgeInsets.all(14.2),
        //        //         child: Text('card here'),
        //        //       ),
        //        //
        //        //
        //        //     ),
        //        //   )
        //        //   HERE FULL COLUM ///////////////////////////////////////
        //        //  body: Container(
        //        //    color: Colors.grey,
        //        //    child: Column(
        //        //      // mainAxisAlignment: MainAxisAlignment.start,
        //        //      // mainAxisAlignment: MainAxisAlignment.end,
        //        //      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //        //      // mainAxisAlignment: MainAxisAlignment.center,
        //        //      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //        //      // crossAxisAlignment: CrossAxisAlignment.end,
        //        //      crossAxisAlignment: CrossAxisAlignment.stretch,
        //        //      // verticalDirection: VerticalDirection.up,
        //        //      // mainAxisSize: MainAxisSize.max,
        //        //      // mainAxisSize: MainAxisSize.min,
        //        //      children: [
        //        //        Container(color: Colors.black, child: Text("cl1", style: TextStyle(color: Colors.red),), width: 100, height: 50),
        //        //        Container(color: Colors.blue, width: 100,height: 50),
        //        //        Container(color: Colors.yellow,width: 100,height: 50)
        //        //      ],
        //        //    ),
        //        //  ),
        //
        //          ///////////HERE FULL ROWS WIDGETS
        //          // body: Row(
        //          //   // mainAxisSize: MainAxisSize.max,
        //          //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        //          //   // crossAxisAlignment: CrossAxisAlignment.stretch,
        //          //   // textDirection: TextDirection.rtl,
        //          //   children:[
        //          //     Container(color: Colors.red, width: 50, height: 100,margin: EdgeInsets.all(2.6)),
        //          //    // const Spacer(flex: 1),
        //          //     VerticalDivider(
        //          //       color: Colors.black,
        //          //       width: 30,
        //          //       thickness: 20,
        //          //       indent: 50,
        //          //       endIndent: 90,
        //          //     ),
        //          //     Container(color: Colors.blue, height: 100,width: 50),
        //          //     // Spacer(flex: 1),
        //          //     Container(color: Colors.green,height: 100, width: 50,),
        //          //      // VerticalDivider(
        //          //      //   color: Colors.black,
        //          //      // )
        //          //   ],
        //          //
        //          // ),
        //
        //          //////////HERE FULL STACK WIDGETS
        //          //  body: Stack(
        //          //    alignment: Alignment(1, 2),
        //          //    // alignment: Alignment.center,
        //          //    // fit: StackFit.expand,
        //          //    children: [
        //          //      Container(color: Colors.black,width: 200, height: 200,),
        //          //      Container(color: Colors.green,width: 150, height: 150,),
        //          //      Container(color: Colors.red,width: 100,height: 100, child: Text('Stack', style: TextStyle(color: Colors.white, ),), )
        //          //    ],
        //          //  ),
        //          // body: SizedBox(
        //          //   width: double.infinity,
        //          //   height: 200,
        //          //   child: Stack(
        //          //     children: [
        //          //    Positioned(child: Text('box'))
        //          //     ],
        //          //   ),
        //          // ),
        //
        //          ///////////////COMBINING ROWS AND COLUM
        // //         body: Container(
        // //           padding: EdgeInsets.all(10),
        // //           child: Row(
        // //             mainAxisAlignment: MainAxisAlignment.center,
        // //             children: [
        // //               Column(
        // //                 children: [
        // //                     Container(color: Colors.blue,width: 100,
        // //
        // //                       child: Icon(Icons.file_upload, color: Colors.indigo, ),
        // //
        // //                     ),
        // //                   Container(
        // //                   color: Colors.yellow,
        // //                   child: CircleAvatar(
        // //                    radius: 90,
        // //
        // //                     backgroundColor: Colors.blue,
        // //                     backgroundImage: AssetImage('assets/images/14.jpg'),
        // //
        // //   ),
        // // )
        // //
        // //
        // //                 ],
        // //
        // //               )
        // //             ],
        // //           ),
        // //         ),
        //
        //         body: Center(
        //           // child: ElevatedButton(
        //           //   onPressed: () {
        //           //     showAboutDialog(
        //           //       context: context,
        //           //       applicationIcon: FlutterLogo(),
        //           //       applicationName: 'Flutter',
        //           //       applicationVersion: '1.0.0',
        //           //       applicationLegalese: 'my data',
        //           //       children: [
        //           //         Text('Extra info goes here'),
        //           //       ],
        //           //     );
        //           //   },
        //           //   child: Text("Click"),
        //           // ),
        //
        //           child: ElevatedButton(
        //               onPressed: (){
        //                 showDialog(
        //                     context: context,
        //                     builder: (context)=>AlertDialog(
        //                       actions: [
        //                         TextButton(
        //                             onPressed: (){
        //                               Navigator.of(context).pop();
        //                             }, child: Text('Close')
        //                         )
        //                       ],
        //                     )
        //                 );
        //               },
        //               child: Text('alert')

        // body: Chip(
        //     label: Text("Chip"),
        //   onDeleted: (){},
        // ),

        // body: Center(
        //   child: ClipOval(
        //     child: Container(
        //       color: Colors.blue,
        //       width: 100,
        //       height: 100,
        //       child: Center(
        //         child: Text("data", style: TextStyle(color: Colors.red),),
        //       ),
        //     ),
        //   ),
        // ),

        // body: Center(
        //   child: CloseButton(
        //     color: Colors.red,
        //     onPressed: (){
        //       debugPrint("closed");
        //     },
        //   ),
        // ),


      //   floatingActionButton: FloatingActionButton(
      //     onPressed: () {},
      //     backgroundColor: Colors.blue,
      //     child: Text('footer', style: TextStyle(color: Colors.black)),
      //
      //   ),
      // ),

      // ),

      // ),
//     );
//   }
// }

//////////////////////////////ALERT/////////////////////

//
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomePage(),
//     );
//   }
// }
//
// class HomePage extends StatelessWidget {
//   const HomePage({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Alert Example"),
//         backgroundColor: Colors.indigo,
//         actions: [
//           IconButton(onPressed: (){},
//               icon: Icon(Icons.person_outline, weight: 30, size: 30, color: Colors.white,)
//           )
//
//         ],
//
//         leading: IconButton(
//             onPressed: (){},
//             icon: Icon(Icons.notifications, size: 30, color: Colors.white)
//
// ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.only(
//               bottomLeft: Radius.circular(34),
//             bottomRight: Radius.circular(34)
//           )
//         ),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             showDialog(
//               context: context,
//               builder: (context) {
//                 return AlertDialog(
//                   title: Text('Hello!'),
//                   content: Text('This is an alert dialog.'),
//
//                   actions: [
//                     TextButton(
//                       onPressed: () {
//                         Navigator.of(context).pop();
//                       },
//                       child: Text('Close'),
//                     ),
//                   ],
//                 );
//               },
//             );
//           },
//           child: Text('Show Alert'),
//         ),
//       ),
//     );
//   }
// }




/////// Simple Application ////////////




// import 'package:flutter/material.dart';
//
// void main()=> runApp(MaterialApp(
//   home: Project1(),
//
// ));
//
// class Project1 extends StatelessWidget {
//   const Project1({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black38,
//       appBar: AppBar(
//         title: Text('afidhu ID'),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//         elevation: 0,
//       ),
//       drawer: Drawer(
//         backgroundColor: Colors.indigo,
//         child: ListView(
//           children: [
//             ListTile(title: Text('item 1'),)
//           ],
//         ),
//       ),
//       body: Padding(
//           padding: EdgeInsets.fromLTRB(10, 15,2,7),
//         child: Column(
//           // crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               radius: 90,
//              backgroundImage: AssetImage('assets/images/14.jpg'),
//             ),
//             Divider(
//               height: 12,
//               thickness: 3,
//             ),
//             Text('Name',
//               style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 10,
//                   letterSpacing: 2.2
//
//               ),
//             ),
//             SizedBox(height: 20, width: 10,),
//             Text('Euro CLI',
//               style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                   letterSpacing: 2.2
//
//               ),
//             ),
//
//             Text('current user',
//               style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 12,
//                   letterSpacing: 2.2
//
//               ),
//             ),
//             SizedBox(width: 20, height: 10,),
//             Row(
//
//               // crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//
//                 Icon(
//                     Icons.email_rounded,
//                   color: Colors.white,
//                 ),
//                 SizedBox(width: 2,),
//                 Text('afidhu@gmail.com',
//                   style: TextStyle(color: Colors.white, ),
//                 )
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//
//   }
// }
//
//
//




import 'package:flutter/material.dart';
import 'listData.dart';

void main()=> runApp(MaterialApp(
  home: ListData(),
));



class ListData extends StatelessWidget {

  // List<String> Mylist =[
  //   'apple',
  //   'Orange',
  //   'Banana'
  // ];

  List <AllList> Mylist =[
    AllList(author: 'juma jasan from tanga', name: 'juma jumas'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List data'),
        backgroundColor: Colors.blue,
        titleSpacing: 2,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // children: Mylist.map((item)=>Text(item)).toList(),
        // children: Mylist.map((item){
        //   return Center(
        //      child:  Text(item,  style: TextStyle(),),
        //   );
        // }).toList(),

          // children: Mylist.map((item) {
          //   return Text(item, style: TextStyle());
          // }).toList(),
        children: Mylist.map((item) {
          return Card(
            elevation: 10,
            color: Colors.grey,
            margin: EdgeInsets.fromLTRB(12, 5, 2, 4),

            child: Column(
              children: [
            Text('Name :${item.name}'),
            SizedBox(height: 20, width: 10,),
                Divider(height: 12, color: Colors.black38,thickness: 2,endIndent: 1, indent: 1,),
                Text(' Author:${item.author}'),
              ],
            ),

          );

        }).toList(),
      ),
    );
  }
}
