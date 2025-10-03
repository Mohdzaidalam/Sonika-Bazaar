import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rechargeapp/widgets/custom_text_field.dart';
import '../../provider/business_api_provider.dart';
// import 'business_api_provider.dart';
import 'package:image_picker/image_picker.dart';


class KycScreen extends StatefulWidget {
  const KycScreen({super.key});

  @override
  State<KycScreen> createState() => _KycScreenState();
}

class _KycScreenState extends State<KycScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _accountName = TextEditingController();
  final TextEditingController _accountNumber = TextEditingController();
  final TextEditingController _ifsc = TextEditingController();
  final TextEditingController _bankName = TextEditingController();
  final TextEditingController _dob = TextEditingController();
  final TextEditingController _aadhar = TextEditingController();
  final TextEditingController _mobile = TextEditingController();

  File? _frontImage;
  File? _backImage;
  File? _panImage;

  Future<void> _pickImage(Function(File) onPicked) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => onPicked(File(picked.path)));
    }
  }

  Widget _imagePickerTile(String label, File? image, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(10),
          color: Colors.grey.shade100,
        ),
        child: image != null
            ? ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.file(image, fit: BoxFit.cover, width: double.infinity),
        )
            : Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.upload_file, color: Colors.blue),
              const SizedBox(width: 8),
              Text(label, style: const TextStyle(color: Colors.blue)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BusinessApiProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("KYC Apply"),
        backgroundColor: Colors.blue.shade700,
        elevation: 0,
      ),
      body: Container(
        color: Colors.grey.shade200,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        CustomTextField(controller: _accountName, label: "Account Name", icon: Icons.person),
                        const SizedBox(height: 12),
                        CustomTextField(controller: _accountNumber, label: "Account Number", icon: Icons.account_balance),
                        const SizedBox(height: 12),
                        CustomTextField(controller: _ifsc, label: "IFSC", icon: Icons.code),
                        const SizedBox(height: 12),
                        CustomTextField(controller: _bankName, label: "Bank Name", icon: Icons.account_balance_outlined),
                        const SizedBox(height: 12),
                        CustomTextField(controller: _dob, label: "DOB", icon: Icons.date_range),
                        const SizedBox(height: 12),
                        CustomTextField(controller: _aadhar, label: "Aadhar No", icon: Icons.credit_card),
                        const SizedBox(height: 12),
                        CustomTextField(controller: _mobile, label: "Mobile No", icon: Icons.phone),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Text("Upload Documents", style: Theme.of(context).textTheme.titleMedium),
                _imagePickerTile("Upload Front Image", _frontImage, () => _pickImage((file) => _frontImage = file)),
                _imagePickerTile("Upload Back Image", _backImage, () => _pickImage((file) => _backImage = file)),
                _imagePickerTile("Upload Pan Card", _panImage, () => _pickImage((file) => _panImage = file)),

                const SizedBox(height: 20),
                provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.blue.shade700,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        if (_frontImage == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please upload Front Image")),
                          );
                          return;
                        }
                        if (_backImage == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please upload Back Image")),
                          );
                          return;
                        }
                        if (_panImage == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please upload PAN Card")),
                          );
                          return;
                        }

                        bool success = await provider.applyKyc(
                          accountName: _accountName.text,
                          accountNumber: _accountNumber.text,
                          ifsc: _ifsc.text,
                          bankName: _bankName.text,
                          dob: _dob.text,
                          aadharNo: _aadhar.text,
                          mobileNo: _mobile.text,
                          kycFrontImage: _frontImage!,
                          kycBackImage: _backImage!,
                          pancardImage: _panImage!,
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(provider.message ?? "Error")),
                        );

                        if (success) Navigator.pop(context);
                      }
                    },
                    child: const Text("Submit KYC", style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
