import 'package:flutter/material.dart';
import 'package:hostalapp/widget/card.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              InfoCard(title: 'Total Students', value: '320', icon: Icons.people, color: Colors.blue),
              InfoCard(title: 'Paid Students', value: '240', icon: Icons.check_circle, color: Colors.green),
              InfoCard(title: 'Unpaid Students', value: '80', icon: Icons.warning, color: Colors.orange),
              InfoCard(title: 'Single Rooms', value: '120', icon: Icons.bed, color: Colors.purple),
            ],
          ),
          const SizedBox(height: 16),
          const InfoCard(title: 'Double Rooms', value: '90', icon: Icons.bedroom_parent, color: Colors.teal),
          const SizedBox(height: 16),
          const InfoCard(title: 'Total Registrations', value: '450', icon: Icons.assignment, color: Colors.indigo),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.payment, color: Colors.green),
              title: const Text('Payment History'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Online Paid: ₹1,92,000'),
                  Text('Cash Paid: ₹58,500'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
