import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rechargeapp/provider/business_api_provider.dart';
import 'package:rechargeapp/widgets/custom_text_field.dart';

class TopupWalletPgScreen extends StatefulWidget {
  const TopupWalletPgScreen({super.key});

  @override
  State<TopupWalletPgScreen> createState() => _TopupWalletPgScreenState();
}

class _TopupWalletPgScreenState extends State<TopupWalletPgScreen> {
  final TextEditingController _amountController = TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    final api = Provider.of<BusinessApiProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Topup Wallet"),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pinkAccent, Colors.purple],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 4,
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
                'https://static.vecteezy.com/system/resources/previews/003/586/624/non_2x/top-up-add-your-money-balance-illustration-on-mobile-phone-device-for-financial-application-e-wallet-or-digital-currency-concept-vector.jpg',
                height: 180,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 30),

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
                      "Enter Topup Amount",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Amount Field
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Amount",
                        prefixIcon: const Icon(Icons.account_balance_wallet,
                            color: Colors.pinkAccent),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Submit Button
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
                        onPressed: _loading
                            ? null
                            : () async {
                          if (_amountController.text.isEmpty) return;

                          setState(() => _loading = true);
                          final response = await api.topupWalletPg(
                              _amountController.text);
                          setState(() => _loading = false);

                          if (response['status'] == true) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(response['message']),
                                backgroundColor: Colors.green,
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Topup Failed"),
                                backgroundColor: Colors.red,
                              ),
                            );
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
                              "Topup Now",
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
