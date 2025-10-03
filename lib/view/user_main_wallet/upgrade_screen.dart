import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../provider/business_api_provider.dart';
// import 'upgrade_provider.dart';

class UpgradeScreen extends StatefulWidget {
  const UpgradeScreen({super.key});

  @override
  State<UpgradeScreen> createState() => _UpgradeScreenState();
}

class _UpgradeScreenState extends State<UpgradeScreen> {
  int selectedUpgradeBy = 1; // 1 = By Pin, 2 = By Wallet
  String? selectedPackageId;
  final TextEditingController pinController = TextEditingController();
  final String userId = "41023"; // Example
  final String memberID = "SBPL815492"; // Example

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<BusinessApiProvider>(context, listen: false)
          .fetchUpgradeData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text("Upgrade"),
        centerTitle: true,
        elevation: 0,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.errorMessage != null
          ? Center(child: Text(provider.errorMessage!))
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Available Packages",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Package List with Card UI
            ...provider.packages.map((pkg) {
              final isSelected =
                  selectedPackageId == pkg["id"].toString();
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: isSelected
                        ? Colors.pinkAccent
                        : Colors.grey.shade300,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                elevation: 2,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  title: Text(
                    pkg["package_name"],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    "₹ ${pkg["final_amount"]}",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle,
                      color: Colors.pinkAccent)
                      : const Icon(Icons.radio_button_off,
                      color: Colors.grey),
                  onTap: () {
                    setState(() =>
                    selectedPackageId = pkg["id"].toString());
                  },
                ),
              );
            }),

            const SizedBox(height: 20),

            const Text(
              "Upgrade By",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            // Upgrade By (Pin / Wallet) - Styled Chips
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ChoiceChip(
                  label: const Text("By Pin"),
                  labelStyle: TextStyle(
                    color: selectedUpgradeBy == 1
                        ? Colors.white
                        : Colors.black87,
                  ),
                  selectedColor: Colors.blue,
                  selected: selectedUpgradeBy == 1,
                  onSelected: (_) {
                    setState(() => selectedUpgradeBy = 1);
                  },
                ),
                const SizedBox(width: 12),
                ChoiceChip(
                  label: const Text("By Wallet"),
                  labelStyle: TextStyle(
                    color: selectedUpgradeBy == 2
                        ? Colors.white
                        : Colors.black87,
                  ),
                  selectedColor: Colors.green,
                  selected: selectedUpgradeBy == 2,
                  onSelected: (_) {
                    setState(() => selectedUpgradeBy = 2);
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Pin Field (only if By Pin selected)
            if (selectedUpgradeBy == 1)
              TextField(
                controller: pinController,
                decoration: InputDecoration(
                  labelText: "Enter PIN",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.lock_outline),
                ),
                obscureText: true,
              ),

            const SizedBox(height: 30),

            // Upgrade Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: selectedPackageId == null
                    ? null
                    : () async {
                  final success = await provider.upgrade(
                    context: context,
                    upgradeBy: selectedUpgradeBy,
                    packageId: selectedPackageId!,
                    memberID: memberID,
                    pinToken: selectedUpgradeBy == 1
                        ? pinController.text
                        : null,
                  );

                  if (success) {

                  }
                },
                child: const Text("Upgrade Now"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
