import 'package:e_commerce_ul/pages/booking.dart';
import 'package:e_commerce_ul/pages/cart.dart';
import 'package:e_commerce_ul/pages/home.dart';
import 'package:flutter/material.dart';
class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {

  int myCurrentIndex=0;
  List<Widget> pages =[
    HomePage(),
    CartPage(),
    Booking(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[myCurrentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: myCurrentIndex,
        elevation: 10,
         backgroundColor: Colors.white60,
        selectedItemColor: Colors.blue,
        onTap: (val){
          setState(() {
            myCurrentIndex=val;
          });
        },
          items: [
            BottomNavigationBarItem(
              backgroundColor: Colors.grey,

                icon: Icon(Icons.home),
              label: 'Home'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart),
                label: 'Cart'
            ),
            BottomNavigationBarItem(
              backgroundColor: Colors.redAccent,
                icon: Icon(Icons.book_online),
                label: 'booking'
            ),
          ]
      ),
    );
  }
}
