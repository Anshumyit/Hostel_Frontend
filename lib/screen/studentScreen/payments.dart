import 'package:flutter/material.dart';
import 'package:hostalapp/Provider/studentController/bottomcontroller.dart';
import 'package:hostalapp/custom/toolbar.dart';
import 'package:provider/provider.dart';


class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: CustomToolbar(
        title: "Payments",
        showBack: true,
        onBackTap: () {
          context.read<BottomController>().goHome();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Payment Method",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            paymentOption(
              icon: Icons.qr_code,
              title: "UPI Payment",
              subtitle: "Pay using Google Pay, PhonePe, Paytm",
              onTap: () {
                // TODO: UPI logic
              },
            ),

            paymentOption(
              icon: Icons.credit_card,
              title: "Card / Debit",
              subtitle: "Visa, MasterCard, RuPay",
              onTap: () {
                // TODO: Card payment logic
              },
            ),

            // 🏦 BANK TRANSFER
            paymentOption(
              icon: Icons.account_balance,
              title: "Bank Transfer",
              subtitle: "Transfer via bank account",
              onTap: () {
                // TODO: Bank transfer logic
              },
            ),
          ],
        ),
      ),
    );
  }
}


Widget paymentOption({
  required IconData icon,
  required String title,
  required String subtitle,
  required VoidCallback onTap,
}) {
  return Card(
    margin: const EdgeInsets.only(bottom: 12),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.indigo.withOpacity(0.1),
        child: Icon(icon, color: Colors.indigo),
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    ),
  );
}
