import 'package:flutter/material.dart';
import 'package:hostalapp/screen/LoginDeshboard.dart';
import 'package:hostalapp/screen/studentScreen/login.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Role"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            roleCard(
              context,
              title: "Student",
              icon: Icons.school,
              color: Colors.blue,
            ),
            roleCard(
              context,
              title: "Admin",
              icon: Icons.admin_panel_settings,
              color: Colors.red,
            ),
            roleCard(
              context,
              title: "Manager",
              icon: Icons.manage_accounts,
              color: Colors.green,
            ),
            roleCard(
              context,
              title: "Parent",
              icon: Icons.people,
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget roleCard(
      BuildContext context, {
        required String title,
        required IconData icon,
        required Color color,
      }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => LoginScreen(role: title),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color, width: 2),
          color: color.withOpacity(0.08),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
