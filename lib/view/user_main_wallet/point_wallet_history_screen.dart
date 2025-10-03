import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/business_api_provider.dart';

class PointWalletHistoryScreen extends StatefulWidget {
  const PointWalletHistoryScreen({super.key});

  @override
  State<PointWalletHistoryScreen> createState() => _PointWalletHistoryScreenState();
}

class _PointWalletHistoryScreenState extends State<PointWalletHistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<BusinessApiProvider>(context, listen: false).fetchPointWalletHistory());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("Point Wallet History")),
      body: RefreshIndicator(
        onRefresh: () async => await provider.fetchPointWalletHistory(),
        child: provider.isLoadingPointWallet
            ? const Center(child: CircularProgressIndicator())
            : provider.pointWalletError != null
            ? Center(child: Text(provider.pointWalletError!))
            : provider.pointWalletHistory.isEmpty
            ? const Center(child: Text("No history found"))
            : ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: provider.pointWalletHistory.length,
          itemBuilder: (context, index) {
            final item = provider.pointWalletHistory[index];
            return Card(
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor:
                  item["amount_type"] == "credit"
                      ? Colors.green
                      : Colors.red,
                  child: Text(
                    item["transaction_type"] ?? "",
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text("Amount: ${item["amount"]} Points"),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Before: ${item["before_balance"]}"),
                    Text("After: ${item["after_balance"]}"),
                    Text("Date: ${item["date"]}"),
                    Text("Desc: ${item["description"]}"),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
