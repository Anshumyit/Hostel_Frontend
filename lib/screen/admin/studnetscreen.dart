import 'package:flutter/material.dart';
import 'package:hostalapp/model/adminmodel/student.dart';
import 'package:hostalapp/screen/admin/studentDetailsScreen.dart';


class StudentsScreen extends StatelessWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final students = [
      Student(name: 'Rahul Sharma', id: 'RA102', paid: true),
      Student(name: 'Neha Singh', id: 'NE103', paid: true),
      Student(name: 'Priya Verma', id: 'PR104', paid: false),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Students')),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final s = students[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(s.name),
              subtitle: Text('ID: ${s.id}'),
              trailing: Chip(
                label: Text(s.paid ? 'Paid' : 'Unpaid'),
                backgroundColor: s.paid ? Colors.green : Colors.orange,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StudentDetailScreen(),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
