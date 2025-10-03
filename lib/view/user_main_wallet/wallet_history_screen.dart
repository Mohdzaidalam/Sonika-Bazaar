import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/business_api_provider.dart';
class WalletHistoryScreen extends StatefulWidget {
  const WalletHistoryScreen({super.key});

  @override
  State<WalletHistoryScreen> createState() => _WalletHistoryScreenState();
}

class _WalletHistoryScreenState extends State<WalletHistoryScreen> {
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      Provider.of<BusinessApiProvider>(context, listen: false).fetchWalletHistory();
      _isInitialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Wallet History"),
        centerTitle: true,
        elevation: 3,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pinkAccent, Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.walletHistory.isEmpty
          ? const Center(child: Text("No records found"))
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: provider.walletHistory.length,
        itemBuilder: (context, index) {
          final item = provider.walletHistory[index];
          final isCredit = item.type.contains("Cr");

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundColor: isCredit ? Colors.green : Colors.red,
                child: Icon(
                  isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                  color: Colors.white,
                ),
              ),
              title: Text(
                "${isCredit ? "+" : "-"} ${item.amount}",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isCredit ? Colors.green : Colors.red,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Before: ${item.beforeBalance}"),
                  Text("After: ${item.afterBalance}"),
                  Text("Note: ${item.description}"),
                ],
              ),
              trailing: Text(
                item.createdAt,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
          );
        },
      ),
    );
  }
}






class WalletHistoryModel {
  final int id;
  final String beforeBalance;
  final String amount;
  final String type;
  final String afterBalance;
  final String createdAt;
  final String description;

  WalletHistoryModel({
    required this.id,
    required this.beforeBalance,
    required this.amount,
    required this.type,
    required this.afterBalance,
    required this.createdAt,
    required this.description,
  });

  factory WalletHistoryModel.fromJson(Map<String, dynamic> json) {
    return WalletHistoryModel(
      id: json['id'],
      beforeBalance: json['before_balance'] ?? '',
      amount: json['amount'] ?? '',
      type: json['type'] ?? '',
      afterBalance: json['after_balance'] ?? '',
      createdAt: json['created_at'] ?? '',
      description: json['description'] ?? '',
    );
  }
}

