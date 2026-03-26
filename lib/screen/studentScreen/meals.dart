import 'package:flutter/material.dart';
import 'package:hostalapp/Provider/studentController/bottomcontroller.dart';
import 'package:hostalapp/Provider/studentController/daycontroller.dart';
import 'package:hostalapp/custom/toolbar.dart';
import 'package:provider/provider.dart';


class MealScreen extends StatelessWidget {
  const MealScreen({super.key});

  final Map<String, Map<String, List<String>>> weeklyMenu = const {
    "Monday": {
      "Breakfast": ["Poha", "Bread Butter", "Milk"],
      "Lunch": ["Rice", "Dal", "Mixed Veg"],
      "Dinner": ["Roti", "Paneer Curry", "Salad"],
    },
    "Tuesday": {
      "Breakfast": ["Idli", "Sambar", "Tea"],
      "Lunch": ["Rice", "Chole", "Vegetable Curry"],
      "Dinner": ["Paratha", "Curd", "Salad"],
    },
    "Wednesday": {
      "Breakfast": ["Upma", "Banana", "Milk"],
      "Lunch": ["Rice", "Dal", "Palak Paneer"],
      "Dinner": ["Roti", "Paneer Butter Masala", "Salad"],
    },
    "Thursday": {
      "Breakfast": ["Dosa", "Coconut Chutney", "Tea"],
      "Lunch": ["Rice", "Rajma", "Veg Curry"],
      "Dinner": ["Paratha", "Chole", "Salad"],
    },
    "Friday": {
      "Breakfast": ["Bread Omelette", "Milk", "Fruit"],
      "Lunch": ["Rice", "Dal Tadka", "Mixed Veg"],
      "Dinner": ["Roti", "Paneer Curry", "Salad"],
    },
    "Saturday": {
      "Breakfast": ["Poha", "Tea", "Banana"],
      "Lunch": ["Rice", "Dal Fry", "Vegetable Sabzi"],
      "Dinner": ["Roti", "Egg Curry", "Salad"],
    },
    "Sunday": {
      "Breakfast": ["Pancakes", "Milk", "Fruit"],
      "Lunch": ["Biryani", "Raita", "Salad"],
      "Dinner": ["Roti", "Paneer Curry", "Salad"],
    },
  };

  @override
  Widget build(BuildContext context) {
    /*final dayController = context.watch<DayController>();*/
    final dayController =Provider.of<DayController>(context,listen: false);
    final selectedDay = dayController.selectedDay;
    final dayMenu = weeklyMenu[selectedDay]!;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: CustomToolbar(
          title: "Daily Menu",
          showBack: true,
          onBackTap: () {
            context.read<BottomController>().goHome();

          },
        ),
        body: Column(
          children: [
            // Horizontal day list
            SizedBox(
              height: 60,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: weeklyMenu.keys.map((day) {
                  final isSelected = day == selectedDay;
                  return GestureDetector(
                    onTap: () {
                      /*context.read<DayController>().selectDay(day);*/
                      dayController.selectDay(day);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.blue : Colors.grey[300],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        day,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const TabBar(
              labelColor: Colors.black,
              tabs: [
                Tab(text: "Breakfast"),
                Tab(text: "Lunch"),
                Tab(text: "Dinner"),
              ],
            ),

            Expanded(
              child: TabBarView(
                children: [
                  Meal(
                    time: "7:30 AM - 9:30 AM",
                    items: dayMenu["Breakfast"]!,
                  ),
                  Meal(
                    time: "12:30 PM - 2:30 PM",
                    items: dayMenu["Lunch"]!,
                  ),
                  Meal(
                    time: "7:30 PM - 9:30 PM",
                    items: dayMenu["Dinner"]!,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Meal extends StatelessWidget {
  final String time;
  final List<String> items;

  const Meal({
    super.key,
    required this.time,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Timing: $time",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...items.map(
                (item) => Card(
              child: ListTile(
                leading: const Icon(Icons.restaurant),
                title: Text(item),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
