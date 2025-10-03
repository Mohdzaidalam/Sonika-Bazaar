import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  final List<Map<String, dynamic>> _orders = const [
    {
      "id": "ORD-1001",
      "date": "2025-08-10",
      "status": "Delivered",
      "total": 59.99
    },
    {
      "id": "ORD-1002",
      "date": "2025-08-08",
      "status": "Processing",
      "total": 120.50
    },
    {
      "id": "ORD-1003",
      "date": "2025-08-05",
      "status": "Shipped",
      "total": 85.00
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final order = _orders[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Order ID: ${order["id"]}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text("Date: ${order["date"]}"),
                  Text("Status: ${order["status"]}",
                      style: TextStyle(
                        color: order["status"] == "Delivered"
                            ? Colors.green
                            : order["status"] == "Processing"
                            ? Colors.orange
                            : Colors.blue,
                        fontWeight: FontWeight.w600,
                      )),
                  const SizedBox(height: 4),
                  Text("Total: \$${order["total"].toStringAsFixed(2)}"),
                  const SizedBox(height: 8),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
