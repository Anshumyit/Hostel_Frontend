import 'package:flutter/material.dart';


class OutingsScreen extends StatefulWidget {
  const OutingsScreen({super.key});

  @override
  State<OutingsScreen> createState() => _OutingsScreenState();
}

class _OutingsScreenState extends State<OutingsScreen> {
  int selectedTab = 0; // 0-pending, 1-approved, 2-rejected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Outing Requests"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          /// Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  _tabButton("Pending", 0),
                  _tabButton("Approved", 1),
                  _tabButton("Rejected", 2),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          /// List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _pendingCard(
                  name: "Arvind Yadav",
                  time: "April 8  9:00 AM - 7:00 PM",
                ),
                _parentStatusCard(
                  name: "Aman Gupta",
                  time: "April 7  10:00 AM - 5:00 PM",
                  approved: true,
                ),
                _parentStatusCard(
                  name: "Sneha Singh",
                  time: "April 8  11:00 AM - 6:00 PM",
                  approved: false,
                ),
                _parentStatusCard(
                  name: "Aman Kumar",
                  time: "April 8  11:00 AM - 6:00 PM",
                  approved: false,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Tab Button
  Widget _tabButton(String text, int index) {
    final bool isSelected = selectedTab == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedTab = index);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue.shade100 : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.blue : Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  /// Pending (Admin action)
  Widget _pendingCard({required String name, required String time}) {
    return _card(
      child: Column(
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundImage:
              NetworkImage("https://i.pravatar.cc/150?img=11"),
            ),
            title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(time),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                    ),
                    onPressed: () {},
                    child: const Text("Reject"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    onPressed: () {},
                    child: const Text("Approve"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Parent Approved / Rejected
  Widget _parentStatusCard({
    required String name,
    required String time,
    required bool approved,
  }) {
    return _card(
      child: Column(
        children: [
          ListTile(
            leading: const CircleAvatar(
              backgroundImage:
              NetworkImage("https://i.pravatar.cc/150?img=12"),
            ),
            title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(time),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: approved
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  approved ? Icons.check_circle : Icons.cancel,
                  color: approved ? Colors.green : Colors.red,
                  size: 18,
                ),
                const SizedBox(width: 6),
                Text(
                  approved
                      ? "Accepted by Parent"
                      : "Rejected by Parent",
                  style: TextStyle(
                    color: approved ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Card Wrapper
  Widget _card({required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}
