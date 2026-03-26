import 'package:flutter/material.dart';
import 'package:hostalapp/Provider/admincontroller/bottomcontroller.dart';
import 'package:hostalapp/screen/admin/Roomdetails.dart';
import 'package:hostalapp/screen/admin/complainscreen.dart';
import 'package:hostalapp/screen/admin/dashboardScreen.dart';
import 'package:hostalapp/screen/admin/outingPermission.dart';
import 'package:hostalapp/screen/admin/studnetscreen.dart';
import 'package:provider/provider.dart';

class AdminDashboard extends StatelessWidget {
  AdminDashboard({super.key});

  final List<Widget> pages = [
    DashboardScreen(),
    StudentsScreen(),
    RoomsScreen(),
    OutingsScreen(),
    ComplaintsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<adminButton>(
      builder: (context, value, child) {
        return Scaffold(
          body: pages[value.index],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: value.index,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              value.selectedvalue(index);
            },
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home), label: 'Home'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.people), label: 'Students'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.bed), label: 'Rooms'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.location_on), label: 'Outings'),
              BottomNavigationBarItem(
                  icon: Icon(Icons.report), label: 'Complaints'),
            ],
          ),
        );
      },
    );
  }
}
