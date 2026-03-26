import 'package:flutter/material.dart';

class adminButton with ChangeNotifier{
   int index=0;

   void selectedvalue( value){
     index=value;
     notifyListeners();
 }
}