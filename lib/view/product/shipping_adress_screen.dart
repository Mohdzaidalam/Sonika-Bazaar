import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({super.key});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _stateController = TextEditingController();
  final _addressController = TextEditingController();
  final _localityController = TextEditingController();
  final _cityController = TextEditingController();

  String _addressType = 'Home';
  bool _isDefault = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add New Address"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField(
                label: "Name*",
                controller: _nameController,
                validatorText: "Name is not empty",
              ),
              _buildTextField(
                label: "Phone*",
                controller: _phoneController,
                validatorText: "Phone no. is valid",
                keyboardType: TextInputType.phone,
              ),
              Row(
                children: [
                  Expanded(
                    child: _buildTextField(
                      label: "Pincode*",
                      controller: _pincodeController,
                      validatorText: "Pincode is not empty",
                      keyboardType: TextInputType.number,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildTextField(
                      label: "State*",
                      controller: _stateController,
                      validatorText: "State is not empty",
                    ),
                  ),
                ],
              ),
              _buildTextField(
                label: "Address (House No, Building, Street, Area)*",
                controller: _addressController,
                validatorText: "Address is not empty",
              ),
              _buildTextField(
                label: "Locality/ Town*",
                controller: _localityController,
                validatorText: "Locality/Town is not empty",
              ),
              _buildTextField(
                label: "City/ District*",
                controller: _cityController,
                validatorText: "City/District is not empty",
              ),

              const SizedBox(height: 16),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Type of Address*",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildAddressTypeRadio('Home'),
                  const SizedBox(width: 10),
                  _buildAddressTypeRadio('Office'),
                  const SizedBox(width: 10),
                  _buildAddressTypeRadio('Other'),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Checkbox(
                    value: _isDefault,
                    onChanged: (value) {
                      setState(() => _isDefault = value!);
                    },
                  ),
                  const Text("Make this my default address"),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[600],
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Save logic here
                    }
                  },
                  child: const Text(
                    "Save",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required String validatorText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              labelText: label,
              suffixIcon: const Icon(Icons.check_circle, color: Colors.grey),
              border: const UnderlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) return validatorText;
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAddressTypeRadio(String label) {
    return Expanded(
      child: Row(
        children: [
          Radio<String>(
            value: label,
            groupValue: _addressType,
            activeColor: Colors.red,
            onChanged: (value) {
              setState(() => _addressType = value!);
            },
          ),
          Text(label),
        ],
      ),
    );
  }
}
