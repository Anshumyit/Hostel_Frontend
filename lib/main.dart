import 'package:flutter/material.dart';
import 'package:hostalapp/Provider/admincontroller/bottomcontroller.dart';
import 'package:hostalapp/Provider/studentController/bottomcontroller.dart';
import 'package:hostalapp/Provider/studentController/daycontroller.dart';

import 'package:hostalapp/screen/LoginDeshboard.dart';
import 'package:hostalapp/screen/studentScreen/login.dart';
import 'package:provider/provider.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => BottomController()),
        ChangeNotifierProvider(create: (_) => DayController()),
        ChangeNotifierProvider(create: (_)=>adminButton())
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: RoleSelectionScreen(),
      ),
    );
  }
}



/*void main() {
List<int> number=[7,8,3,1,2];

// bubble sort
for(int i=0; i<number.length-1; i++){
  for(int j=0; j<number.length-i-1; j++){
    if(number[j]>number[j+1]){

      int temp=number[j];
      number[j]=number[j+1];
      number[j+1]=temp;
    }
  }
}
print(number);
}*/

/*void main(){
  List<int> number =[5,2,11,7,15];

  int target=9;

  for(int i=0; i<number.length-1; i++){
    for(int j=i+1; j<number.length-1; j++){
      if(number[i]+number[j]==target){
        print("i and j ${number[i]} and ${number[j]}");
      }
    }
  }
}*/


/*List<int>? twoSum(List<int> arr, int target) {
  int left = 0;
  int right = arr.length - 1;

  while (left < right) {
    int currentSum = arr[left] + arr[right];

    if (currentSum == target) {
      return [left, right]; // indices
    } else if (currentSum < target) {
      left++;
    } else {
      right--;
    }
  }

  return null; // if no pair found
}

void main() {
  List<int> arr = [1, 2, 3, 4, 6];
  int target = 6;

  var result = twoSum(arr, target);
  print(result); // Output: [1, 3]
}*/





