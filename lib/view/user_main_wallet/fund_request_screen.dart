import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../provider/business_api_provider.dart';

class FundRequestScreen extends StatefulWidget {
  const FundRequestScreen({super.key});

  @override
  State<FundRequestScreen> createState() => _FundRequestScreenState();
}

class _FundRequestScreenState extends State<FundRequestScreen> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _txnController = TextEditingController();
  File? _selectedImage;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    }
  }

  void _openAddFundRequestSheet(BusinessApiProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.8,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, controller) {
            return Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                controller: controller,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        height: 5,
                        width: 60,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const Text(
                      "💳 New Fund Request",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.pinkAccent,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Amount
                    TextField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter Amount",
                        prefixIcon: const Icon(Icons.currency_rupee),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Txn ID
                    TextField(
                      controller: _txnController,
                      decoration: InputDecoration(
                        labelText: "Transaction ID",
                        prefixIcon: const Icon(Icons.confirmation_number),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Screenshot upload
                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        height: 150,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade300),
                          color: Colors.grey.shade100,
                        ),
                        child: _selectedImage == null
                            ? const Center(
                          child: Text("📷 Tap to Upload Screenshot"),
                        )
                            : ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.file(
                            _selectedImage!,
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Submit button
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
                        onPressed: () async {
                          if (_amountController.text.isEmpty ||
                              _txnController.text.isEmpty ||
                              _selectedImage == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("⚠️ Please fill all fields"),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          final success = await provider.addFundRequest(
                            amount: _amountController.text,
                            txnId: _txnController.text,
                            screenshot: _selectedImage!,
                            context: context,
                          );
                          if (success) {
                            Navigator.pop(context);
                            _amountController.clear();
                            _txnController.clear();
                            _selectedImage = null;
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("✅ Fund Request Added Successfully"),
                                backgroundColor: Colors.green,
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
                          child: const Center(
                            child: Text(
                              "🚀 Submit Request",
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
            );
          },
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<BusinessApiProvider>(context, listen: false).fetchFundRequests();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Fund Requests"),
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
      ),
      body: provider.isLoadingFundRequest && provider.fundRequests.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : provider.fundRequestError != null
          ? Center(child: Text(provider.fundRequestError!))
          : provider.fundRequests.isEmpty
          ? const Center(child: Text("No Fund Requests Found"))
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: provider.fundRequests.length,
        itemBuilder: (context, index) {
          final req = provider.fundRequests[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(req.screenshotUrl),
                radius: 28,
              ),
              title: Text(
                req.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Account: ${req.accountNo}"),
                  Text("Txn ID: ${req.transactionId}"),
                  Text("Amount: ${req.amount}"),
                  Text("Date: ${req.date}"),
                ],
              ),
              trailing: Text(
                req.status,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: req.status == "Approved"
                      ? Colors.green
                      : Colors.orange,
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddFundRequestSheet(provider),
        label: const Text("Add Request"),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.pinkAccent,
      ),
    );
  }
}





class FundRequestModel {
  final int id;
  final String name;
  final String accountNo;
  final String transactionId;
  final String amount;
  final String screenshotUrl;
  final String date;
  final String status;

  FundRequestModel({
    required this.id,
    required this.name,
    required this.accountNo,
    required this.transactionId,
    required this.amount,
    required this.screenshotUrl,
    required this.date,
    required this.status,
  });

  factory FundRequestModel.fromList(List<dynamic> list) {
    return FundRequestModel(
      id: list[0] as int,
      name: list[1] as String,
      accountNo: list[2] as String,
      transactionId: list[3] as String,
      amount: list[4] as String,
      screenshotUrl: list[5] as String,
      date: list[6] as String,
      status: list[7] as String,
    );
  }
}