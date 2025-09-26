import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {

  final name;
  const WelcomeScreen({super.key, this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(' Welcome page'),
      ),

      body: Center(
        child: Text(' welcome : $name'),
      ),
    );;
  }
}
