import 'package:emasuite/views/home.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.all(10),
        color: Colors.white54,
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Welcome to EMASUITE', style: TextStyle(
            decoration: TextDecoration.underline,
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.orange
          )),
          SizedBox(height: Get.height*0.05,),
          Center(
            child: Image.network('https://www.ema.co.tz/uploads/logo.png', fit: BoxFit.cover),
          ),
          SizedBox(height: Get.height*0.05,),
          Text("EMASUITE is a comprehensive enterprise application software designed to assist businesses of all sizes and across various industries. It provides a complete system encompassing inventory and order management, e-commerce, CRM and marketing, POS, business intelligence, financials, and project management functionalities. This suggests EMASUITE aims to be an all-in-one solution for streamlining business operations, especially within the African market.",
          textAlign: TextAlign.justify,
           textWidthBasis: TextWidthBasis.parent,
           maxLines: 10,
           style: TextStyle(
             letterSpacing: 1,
             fontStyle: FontStyle.normal,
           ),
          ),
          SizedBox(height: 10,),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.orange)
            ),
              onPressed: (){
              Get.to(()=>HomeScreen());
              },
            child: Text('Get Started'),
          )
        ],
      )
      ),
    );
  }
}
