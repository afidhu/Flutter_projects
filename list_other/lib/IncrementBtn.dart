
import 'package:flutter/material.dart';

class MyBtn extends StatefulWidget {
  const MyBtn({super.key,});


  @override
  State<MyBtn> createState() => _MyBtnState();
}

class _MyBtnState extends State<MyBtn> {
  int _numb =0;
  incrementNumber(){
    setState(() {
  _numb++;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 400,
          height: 200,
          color: Colors.black,
          child: Center(
              child: Text('Number: ${_numb}',
                style: TextStyle(
                  color: Colors.white,

                ),
              )
          ),
        ),
        Row(
          children: [
            Container(
              width: 100,
              height: 100,
              margin: EdgeInsets.fromLTRB(13, 13, 12, 4),
              child: ElevatedButton(
                  onPressed: incrementNumber,
                  child: Icon(Icons.add)
              ),
            )
          ],
        )
      ],
    );
  }
}
