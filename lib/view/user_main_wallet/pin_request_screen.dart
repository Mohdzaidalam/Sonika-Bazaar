import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/business_api_provider.dart';

class PinRequestScreen extends StatefulWidget {
  const PinRequestScreen({super.key});

  @override
  State<PinRequestScreen> createState() => _PinRequestScreenState();
}

class _PinRequestScreenState extends State<PinRequestScreen> {
  final TextEditingController tokenController =
  TextEditingController(text: "1251");
  final TextEditingController amountController =
  TextEditingController(text: "100");

  String? _selectedPackageId;
  String? _selectedPackageName;

  final _formKey = GlobalKey<FormState>();
  final String userId = "41090"; // normally from session/login

  @override
  void initState() {
    super.initState();
    // ✅ Call API once page loads
    WidgetsBinding.instance.addPostFrameCallback(
          (_) => context.read<BusinessApiProvider>().fetchPinList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Pin Request"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.pinkAccent,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Request a Pin",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.pinkAccent,
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Package Dropdown
                  DropdownButtonFormField<String>(
                    value: _selectedPackageId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: "Select Package",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      prefixIcon: const Icon(Icons.card_giftcard,
                          color: Colors.pinkAccent),
                    ),
                    items: provider.packageList
                        .map(
                          (pkg) => DropdownMenuItem(
                        value: pkg["id"].toString(),
                        child: Text(
                          "${pkg["package_name"]} - ₹${pkg["final_amount"]}",
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedPackageId = value;
                        _selectedPackageName = provider.packageList
                            .firstWhere((p) =>
                        p["id"].toString() == value)["package_name"];
                      });
                    },
                    validator: (value) =>
                    value == null ? "Select a package" : null,
                  ),

                  if (_selectedPackageName != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      "Selected: $_selectedPackageName",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ],

                  const SizedBox(height: 20),

                  // Token Number
                  TextFormField(
                    controller: tokenController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Token Number",
                      prefixIcon: const Icon(
                        Icons.confirmation_number_outlined,
                        color: Colors.pinkAccent,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? "Enter token number"
                        : null,
                  ),
                  const SizedBox(height: 16),

                  // Amount
                  TextFormField(
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Amount",
                      prefixIcon: const Icon(Icons.currency_rupee,
                          color: Colors.pinkAccent),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) => value == null || value.isEmpty
                        ? "Enter amount"
                        : null,
                  ),

                  const SizedBox(height: 30),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                        if (_formKey.currentState!.validate()) {
                          bool success =
                          await provider.sendPinRequest(
                            packageId: _selectedPackageId!,
                            tokenNumber: tokenController.text,
                            amount: amountController.text,
                          );

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            SnackBar(
                              content: Text(
                                  provider.message ?? "Error"),
                              backgroundColor: success
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          );

                          if (success) Navigator.pop(context);
                        }
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.pinkAccent, Colors.purple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: provider.isLoading
                              ? const CircularProgressIndicator(
                              color: Colors.white)
                              : const Text(
                            "Send Request",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
