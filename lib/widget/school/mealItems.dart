import 'package:flutter/material.dart';

class mealItem extends StatelessWidget {
  final String icon, title, time;

  const mealItem(this.icon, this.title, this.time);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(icon, style: const TextStyle(fontSize: 30)),
        Text(title,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(time, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}