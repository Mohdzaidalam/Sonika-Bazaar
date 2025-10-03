import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class AddFundScreen extends StatelessWidget {
  const AddFundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController amountController = TextEditingController();
    String? selectedMethod;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Funds"),
        centerTitle: true,
        backgroundColor: Colors.pink,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            // Enter Amount
            const Text(
              "Enter Amount",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Enter amount",
                prefixIcon: const Icon(Icons.currency_rupee),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Payment Method Dropdown
            const Text(
              "Select Payment Method",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            StatefulBuilder(
              builder: (context, setState) {
                return DropdownButtonFormField<String>(
                  value: selectedMethod,
                  items: const [
                    DropdownMenuItem(
                      value: "upi",
                      child: Text("UPI"),
                    ),
                    DropdownMenuItem(
                      value: "netbanking",
                      child: Text("Net Banking"),
                    ),
                    DropdownMenuItem(
                      value: "card",
                      child: Text("Debit / Credit Card"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedMethod = value;
                    });
                  },
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              },
            ),


SizedBox(height: 30,),
            // Proceed Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  backgroundColor: Colors.pink,
                ),
                onPressed: () {
                  if (amountController.text.isEmpty || selectedMethod == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please enter amount and select method"),
                      ),
                    );
                    return;
                  }
                  // Handle payment process here
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Proceeding with ₹${amountController.text} via $selectedMethod",
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Proceed",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
