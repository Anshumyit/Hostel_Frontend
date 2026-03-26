// import 'package:flutter/material.dart';
// import 'package:hostalapp/model/adminmodel/student.dart';
//
//
// class StudentDetailScreen extends StatelessWidget {
//   final Student student;
//   const StudentDetailScreen({super.key, required this.student});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(student.name)),
//       body: ListView(
//         padding: const EdgeInsets.all(16),
//         children: [
//           Card(
//             child: ListTile(
//               title: Text(student.name),
//               subtitle: Text('Student ID: ${student.id}'),
//               trailing: Chip(
//                 label: Text(student.paid ? 'Paid' : 'Unpaid'),
//                 backgroundColor: student.paid ? Colors.green : Colors.orange,
//               ),
//             ),
//           ),
//           const SizedBox(height: 12),
//           const Card(
//             child: ListTile(
//               leading: Icon(Icons.bed),
//               title: Text('Room Details'),
//               subtitle: Text('Room No: 102\nType: Single Room'),
//             ),
//           ),
//           const SizedBox(height: 12),
//           const Card(
//             child: ListTile(
//               leading: Icon(Icons.location_on),
//               title: Text('Outing Request'),
//               subtitle: Text(
//                 '18 April 2024\n4:00 PM - 8:00 PM\nReason: Visit Family\nStatus: Pending',
//               ),
//               trailing: Icon(Icons.hourglass_bottom, color: Colors.orange),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class StudentDetailScreen extends StatelessWidget {
  const StudentDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: const Text("Single Rooms"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          /// Occupied / Empty Toggle
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 18),
                        SizedBox(width: 6),
                        Text(
                          "Occupied",
                          style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.event_note, size: 18),
                        SizedBox(width: 6),
                        Text("Empty"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          /// Room + Student Card
          _card(
            child: ListTile(
              leading: const CircleAvatar(
                radius: 26,
                backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=3"),
              ),
              title: const Text(
                "Rahu Sharma",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text("3rd Floor"),
              trailing: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  "Occupied",
                  style: TextStyle(
                      color: Colors.green,
                      fontSize: 12,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          _infoTile("Father's Name", "Anil Sharma"),
          _infoTile("Age", "21"),
          _infoTile(
              "College", "SIES College\nCourse: B.Tech Computer Science"),
          _infoTile(
              "College Address",
              "Sipn - Panvel Express Hwy,\nNerul, Navi Mumbai"),
          _infoTile("Home Town", "Lucknow, Uttar Pradesh"),
        ],
      ),
    );
  }

  /// Common Card
  static Widget _card({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: child,
    );
  }

  /// Info Tile
  static Widget _infoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _card(
        child: ListTile(
          title: Text(
            title,
            style: const TextStyle(
                fontSize: 13, color: Colors.grey),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              value,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        ),
      ),
    );
  }
}
