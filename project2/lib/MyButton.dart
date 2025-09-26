import 'package:flutter/material.dart';

class AllButton extends StatelessWidget {

  final topic;
  final Function callbackFunction;
  const AllButton({super.key,  this.topic, required this.callbackFunction});

  @override
  Widget build(BuildContext context) {
    return
      // Container(
      //   width:200,
      //   height: 50,
      //   // color: Colors.amber,
      //   decoration: BoxDecoration(
      //       color: Colors.green,
      //       borderRadius: BorderRadius.circular(20)
      //   ),
      //   child:ElevatedButton(
      //
      //       onPressed: (){
      //
      //
      //       },
      //     child: Text('click'),
      //
      //   ),
      // )

      GestureDetector(
        onTap: (){
          callbackFunction(topic);
        },
        child: Container(
          width: 250,
          height: 50,
          margin: EdgeInsets.fromLTRB(31, 11, 11, 11),
          decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(20)

          ),
          child: Center(
              child: Text(topic,
                style: TextStyle(
                  color: Colors.white,

                ),
              )
          ),
        ),
      );

  }
}
