import 'package:flutter/material.dart';
import 'package:hostalapp/Provider/studentController/bottomcontroller.dart';
import 'package:hostalapp/screen/bottomscreen.dart';
import 'package:hostalapp/screen/studentScreen/home.dart';
import 'package:hostalapp/screen/studentScreen/meals.dart';
import 'package:hostalapp/screen/studentScreen/payments.dart';
import 'package:hostalapp/screen/studentScreen/rooms.dart';
import 'package:provider/provider.dart';

class BottomScreenDetails extends StatelessWidget {
  BottomScreenDetails({super.key});

  final List<Widget> screens = [
    HomeScreen(),
    MealScreen(),
    RoomScreen(),
    PaymentScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<BottomController>(builder: (context,value,child){
      return Scaffold(
        body: screens[value.selectedIndex],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.black,
          currentIndex: value.selectedIndex,
          onTap: value.changescreen,
          unselectedItemColor: Colors.grey,
          selectedItemColor: Colors.black,
          items:  [
            BottomNavigationBarItem(icon: Icon(Icons.details), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.fastfood), label: "Meals"),
            BottomNavigationBarItem(icon: Icon(Icons.room_service_outlined), label: "Room"),
            BottomNavigationBarItem(icon: Icon(Icons.payment_rounded), label: "Payments"),
          ],
        ),
      );
    });
  }
}




