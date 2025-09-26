import 'package:flutter/material.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 5,

        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20),
              child: Image.asset('images/img1.jpg'),
            ),
          ),
          Text('Discover your food'),
          SizedBox(height: 10),
          Text(
            "All the content and graphics in this e-book are the property of Tutorials Point The user of this e-book is prohibited to reuse, retain, copy, distribute or  contents or a part of contents of this e-book in any manner without written consentof the publisher",
            textAlign: TextAlign.center,
            // overflow: TextOverflow.ellipsis,
          ),
          MaterialButton(
            color:Colors.orange,
            padding: EdgeInsetsGeometry.fromLTRB(20, 1, 20, 1),
            minWidth: 200,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
              onPressed: (){},
            child: Text('Next'),

          )
        ],
      ),
    );
  }
}
