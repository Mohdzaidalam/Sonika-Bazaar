import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/business_api_provider.dart' show BusinessApiProvider;

class ComissionWalletHistory extends StatefulWidget {
  const ComissionWalletHistory({super.key});

  @override
  State<ComissionWalletHistory> createState() => _ComissionWalletHistoryState();
}

class _ComissionWalletHistoryState extends State<ComissionWalletHistory> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<BusinessApiProvider>(context, listen: false)
            .fetchCommissionWalletHistory());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Commission Wallet History")),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.errorMessage != null
          ? Center(child: Text(provider.errorMessage!))
          : provider.commissionWalletHistory.isEmpty
          ? const Center(child: Text("No history found"))
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: provider.commissionWalletHistory.length,
        itemBuilder: (context, index) {
          final item = provider.commissionWalletHistory[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item["amount_type"] == "credit"
                    ? Colors.green
                    : Colors.red,
                child: Text(
                  item["transaction_type"] ?? "",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text("Amount: ₹${item["amount"]}"),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Before: ₹${item["before_balance"]}"),
                  Text("After: ₹${item["after_balance"]}"),
                  Text("Date: ${item["date"]}"),
                  Text("Desc: ${item["description"]}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
