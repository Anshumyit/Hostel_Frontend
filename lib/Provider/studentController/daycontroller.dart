import 'package:flutter/material.dart';

class DayController extends ChangeNotifier {
  String selectedDay = "Monday";



  void selectDay(String day) {
    selectedDay = day;
    notifyListeners();
  }
}
