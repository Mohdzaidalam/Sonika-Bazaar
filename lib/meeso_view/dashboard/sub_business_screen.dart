import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../view/dashboard/business_home_screen.dart';
import '../../view/dashboard/search_screen.dart';

class SubBusinessScreen extends StatelessWidget {
  const SubBusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Business",style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      backgroundColor: const Color(0xFFF5F5F5),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildBusinessCard(
              icon: Icons.business,
              title: "My Business",
              subtitle: "View and manage your business profile",
              onTap: () {
              Get.to(() => BusinessHomeScreen());
              },
            ),
            const SizedBox(height: 16),
            _buildBusinessCard(
              icon: Icons.credit_card,
              title: "My Business Card",
              subtitle: "Check your business card details",
              onTap: () {
               Get.to(() => BusinessScreen());
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBusinessCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: Colors.pink.withOpacity(0.1),
          child: Icon(icon, color: Colors.pink),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
