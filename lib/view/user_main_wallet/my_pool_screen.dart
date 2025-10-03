import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/business_api_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class MyPoolScreen extends StatelessWidget {
  const MyPoolScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Pool Levels"),
        centerTitle: true,
        backgroundColor: Colors.pinkAccent,
      ),
      body: FutureBuilder<List<PoolLevel>>(
        future: provider.fetchPoolLevels(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No pool levels found"));
          }

          final levels = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: levels.length,
            itemBuilder: (context, index) {
              final level = levels[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Top Row with Level Badge + Status
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.pinkAccent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "Level ${level.level}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Icon(
                            level.status == 1
                                ? Icons.check_circle
                                : Icons.lock,
                            color: level.status == 1
                                ? Colors.green
                                : Colors.red,
                            size: 28,
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      /// Info Grid
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          _infoCard("Members", "${level.totalMember}/${level.requiredMember}", Colors.blue),
                          _infoCard("Per User", "₹${level.perUserAmount}", Colors.purple),
                          _infoCard("Income", "₹${level.totalIncome}", Colors.green),
                          _infoCard("Upgrade", "₹${level.upgradeAmount}", Colors.orange),
                          _infoCard("Downline", "${level.totalDownline}", Colors.teal),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// Small reusable info card
  Widget _infoCard(String title, String value, Color color) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w500,
                  fontSize: 12)),
          const SizedBox(height: 4),
          Text(value,
              style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 14)),
        ],
      ),
    );
  }
}



class PoolLevel {
  final int id;
  final int level;
  final int totalMember;
  final int requiredMember;
  final double perUserAmount;
  final double totalIncome;
  final double upgradeAmount;
  final int totalDownline;
  final int status;

  PoolLevel({
    required this.id,
    required this.level,
    required this.totalMember,
    required this.requiredMember,
    required this.perUserAmount,
    required this.totalIncome,
    required this.upgradeAmount,
    required this.totalDownline,
    required this.status,
  });

  factory PoolLevel.fromJson(Map<String, dynamic> json) {
    return PoolLevel(
      id: int.tryParse(json['id'].toString()) ?? 0,
      level: int.tryParse(json['level'].toString()) ?? 0,
      totalMember: int.tryParse(json['total_member'].toString()) ?? 0,
      requiredMember: int.tryParse(json['required_member'].toString()) ?? 0,
      perUserAmount: double.tryParse(json['per_user_amount'].toString()) ?? 0.0,
      totalIncome: double.tryParse(json['total_income'].toString()) ?? 0.0,
      upgradeAmount: double.tryParse(json['upgrade_amount'].toString()) ?? 0.0,
      totalDownline: int.tryParse(json['totalDownline'].toString()) ?? 0,
      status: int.tryParse(json['status'].toString()) ?? 0,
    );
  }
}
