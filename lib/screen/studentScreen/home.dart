import 'package:flutter/material.dart';
import 'package:hostalapp/custom/toolbar.dart';
import 'package:hostalapp/widget/pancard.dart';
import 'package:hostalapp/widget/school/button.dart';
import 'package:hostalapp/widget/school/mealItems.dart';
import 'package:hostalapp/widget/school/roomcard.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: CustomToolbar(
        title: "Welcome to Name",
        showBack: true,
      ),
      /*AppBar(
        backgroundColor: Colors.indigo,
        title: const Text("Welcome to Hostel UI"),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              backgroundImage: NetworkImage(
                "https://i.pravatar.cc/150?img=3",
              ),
            ),
          )
        ],
      ),*/
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PlanCard(
                  color: Colors.orange,
                  title: "Monthly Plan",
                  price: "\$300",
                  subtitle: "/ Month",
                ),
                const SizedBox(width: 10),
                PlanCard(
                  color: Colors.indigo,
                  title: "Yearly Plan",
                  price: "\$3200",
                  subtitle: "/ Year",
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Rooms
            Row(
              children: [
                roomCard(
                  title: "Shared Room",
                  subtitle: "Room Sharing Available",
                  image:
                  "https://images.unsplash.com/photo-1586105251261-72a756497a11",
                ),
                const SizedBox(width: 10),
                roomCard(
                  title: "Private Room",
                  subtitle: "Private Room Available",
                  image:
                  "https://images.unsplash.com/photo-1505691938895-1758d7feb511",
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Meal Plans
            const Text(
              "Meal Plans",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                mealItem("🍳", "Breakfast", "8:00 AM"),
                mealItem("🥗", "Lunch", "1:00 PM"),
                mealItem("🍲", "Dinner", "7:00 PM"),
              ],
            ),

            const SizedBox(height: 20),

            /// Outing & Permission
            const Text(
              "Outing & Permissions",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                actionButton(
                  color: Colors.orange,
                  icon: Icons.location_on,
                  title: "Request Outing",
                  subtitle: "Send Leave Request",
                ),
                const SizedBox(width: 10),
                actionButton(
                  color: Colors.indigo,
                  icon: Icons.people,
                  title: "Notify Parents",
                  subtitle: "Send Permission",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}







