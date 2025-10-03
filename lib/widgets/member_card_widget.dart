import 'package:flutter/material.dart';

class MemberCard extends StatelessWidget {
  final String name;
  final String userCode;
  final String email;
  final String mobile;
  final int level;
  final String paidStatus;

  const MemberCard({
    super.key,
    required this.name,
    required this.userCode,
    required this.email,
    required this.mobile,
    required this.level,
    required this.paidStatus,
  });

  @override
  Widget build(BuildContext context) {
    bool isActive = paidStatus == "1";

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: CircleAvatar(
          backgroundColor: isActive ? Colors.green.shade100 : Colors.red.shade100,
          child: Icon(
            isActive ? Icons.check_circle : Icons.cancel,
            color: isActive ? Colors.green : Colors.red,
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("User Code: $userCode"),
            Text("Email: $email"),
            Text("Mobile: $mobile"),
            Text("Level: $level"),
          ],
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey.shade600,
        ),
      ),
    );
  }
}
