import 'package:flutter/material.dart';
import 'package:rechargeapp/Utils/utils.dart';
import 'package:rechargeapp/widgets/custom_text_field.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../provider/business_api_provider.dart';

class WalletTransferScreen extends StatefulWidget {
  const WalletTransferScreen({super.key});

  @override
  State<WalletTransferScreen> createState() => _WalletTransferScreenState();
}

class _WalletTransferScreenState extends State<WalletTransferScreen> {
  final _amountController = TextEditingController();
  final _passwordController = TextEditingController();
  final _memberId = TextEditingController();
  bool _loading = false;

  Future<void> _transferWallet() async {
    setState(() => _loading = true);

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id') ?? '';

    final api = BusinessApiProvider();
    final response = await api.walletTransfer(
      memberId: _memberId.text.trim(),
      amount: _amountController.text.trim(),
      transactionPassword: _passwordController.text.trim(),
    );

    setState(() => _loading = false);

    if (!mounted) return;

    // Show API response in snack bar
    if (response['status'] == true) {
      Utils.showSuccessSnackBar(
        context: context,
        message: response['message'] ?? "Transfer Successful",
      );
    } else {
      Utils.showErrorSnackBar(
        context: context,
        message: response['message'] ?? "Something went wrong",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Wallet Transfer"),
        centerTitle: true,
        elevation: 4,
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Illustration
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                'https://cdn-icons-png.flaticon.com/512/6915/6915672.png',
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            // Card Form
            Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Enter Transfer Details",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Amount
                    CustomTextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      label: 'Amount',
                      icon: Icons.calculate_sharp,
                    ),
                    const SizedBox(height: 16),

                    // Password
                    CustomTextField(
                      controller: _passwordController,
                      label: 'Transaction Password',
                      icon: Icons.lock,
                    ),
                    const SizedBox(height: 16),

                    // Member ID
                    CustomTextField(
                      controller: _memberId,
                      label: 'Member ID',
                      icon: Icons.perm_identity,
                    ),
                    const SizedBox(height: 30),

                    // Transfer Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _loading ? null : _transferWallet,
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Colors.pinkAccent, Colors.purple],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: _loading
                                ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2.5,
                              ),
                            )
                                : const Text(
                              "Transfer Now",
                              style: TextStyle(
                                fontSize: 16,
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
          ],
        ),
      ),
    );
  }
}
