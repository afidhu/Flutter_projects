import 'package:flutter/material.dart';


class Button2 extends StatelessWidget {
  final Function MyAllBtn2;

  const Button2({super.key, required this.MyAllBtn2});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton(
            onPressed: (){
              MyAllBtn2(' 02');
            },
            child: Icon(
              Icons.abc_outlined, color: Colors.blue, size: 40,weight: 3,
            )
        ),
        SizedBox(width: 10, height: 100, child: Divider(color: Colors.redAccent,thickness: 10, endIndent: 2,indent: 2,),),
        ElevatedButton(
            onPressed: (){
              MyAllBtn2(' 01');
            },
            child: Icon(
              Icons.adb_outlined, color: Colors.blue, size: 40,weight: 3,
            )
        )
      ],

    );

  }
}
