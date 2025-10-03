import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rechargeapp/widgets/custom_text_field.dart';

import '../../authentication/authentication_provider.dart';
class MemberProfileEditScreen extends StatefulWidget {
  const MemberProfileEditScreen({super.key});

  @override
  State<MemberProfileEditScreen> createState() =>
      _MemberProfileEditScreenState();
}

class _MemberProfileEditScreenState extends State<MemberProfileEditScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthenticationProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              CustomTextField(
                controller: _usernameController,
                label: 'Username',
                icon: Icons.person,
                validator: (value) =>
                value!.isEmpty ? 'Enter your username' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(

                controller: _emailController,
                label: 'Email',
                icon: Icons.email,
                validator: (value) =>
                value!.isEmpty ? 'Enter your email' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _mobileController,
                label: 'Mobile',
                icon: Icons.phone,
                validator: (value) =>
                value!.isEmpty ? 'Enter your mobile' : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: _passwordController,
                label: 'Password',
                icon: Icons.lock,
                isPassword: true,
                validator: (value) =>
                value!.isEmpty ? 'Enter your password' : null,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      authProvider.memberProfileEdit(
                        context,
                        _usernameController.text.trim(),
                        _emailController.text.trim(),
                        _mobileController.text.trim(),
                        _passwordController.text.trim(),
                      );
                    }
                  },
                  child: const Text('Save'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}