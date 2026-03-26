/*
import 'package:flutter/material.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold();
  */
/*  return dashboardUI(
      context,
      title: "Parent Dashboard",
      icon: Icons.people,
      color: Colors.orange,
    );*//*

  }
}
*/


import 'package:flutter/material.dart';


class ParentDashboard extends StatefulWidget {
  const ParentDashboard({super.key});

  @override
  State<ParentDashboard> createState() => _ParentDashboardState();
}

class _ParentDashboardState extends State<ParentDashboard> {
  int currentIndex = 0;

  final pages = const [
    OutingRequestScreen(),
    HostelPaymentScreen(),
    PaymentHistoryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parent Dashboard')),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (i) => setState(() => currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.exit_to_app), label: 'Outing'),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: 'Pay Fee'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}

// ---------------- OUTING REQUEST ----------------

class OutingRequestScreen extends StatelessWidget {
  const OutingRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final requests = [
      {'date': '12 Feb 2026', 'reason': 'Family Function', 'status': 'Pending'},
      {'date': '05 Feb 2026', 'reason': 'Medical', 'status': 'Approved'},
      {'date': '28 Jan 2026', 'reason': 'Personal', 'status': 'Rejected'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: requests.length,
      itemBuilder: (context, i) {
        final r = requests[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Date: ${r['date']}', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Reason: ${r['reason']}'),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Chip(label: Text(r['status']!)),
                    if (r['status'] == 'Pending')
                      Row(
                        children: [
                          TextButton(onPressed: () {}, child: const Text('Reject')),
                          ElevatedButton(onPressed: () {}, child: const Text('Accept')),
                        ],
                      )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}

// ---------------- HOSTEL PAYMENT ----------------

class HostelPaymentScreen extends StatelessWidget {
  const HostelPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Hostel Fee Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _infoRow('Student Name', 'Rahul Kumar'),
          _infoRow('Room No', 'B-203 (Double)'),
          _infoRow('Total Fee', '₹80,000'),
          _infoRow('Paid', '₹40,000'),
          _infoRow('Pending', '₹40,000'),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text('Pay Hostel Fee'),
            ),
          )
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// ---------------- PAYMENT HISTORY ----------------

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = [
      {'date': '01 Feb 2026', 'amount': '₹20,000', 'mode': 'Online'},
      {'date': '01 Jan 2026', 'amount': '₹20,000', 'mode': 'Cash'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: history.length,
      itemBuilder: (context, i) {
        final h = history[i];
        return Card(
          child: ListTile(
            leading: const Icon(Icons.receipt_long),
            title: Text(h['amount']!),
            subtitle: Text('${h['date']} • ${h['mode']}'),
          ),
        );
      },
    );
  }
}
