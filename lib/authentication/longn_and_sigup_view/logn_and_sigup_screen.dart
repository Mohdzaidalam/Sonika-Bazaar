import 'package:app_links/app_links.dart';

import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rechargeapp/Utils/utils.dart';
import 'package:rechargeapp/meeso_view/dashboard/my_bottom_navigation_bar.dart';

import '../../resources/refrence_service.dart';
import '../../widgets/custom_text_field.dart';
import '../authentication_provider.dart';


class LoginAndSignupScreen extends StatefulWidget {
  final bool isLogin;
  const LoginAndSignupScreen({super.key, required this.isLogin});

  @override
  State<LoginAndSignupScreen> createState() => _LoginAndSignupScreenState();

}

class _LoginAndSignupScreenState extends State<LoginAndSignupScreen> {
  final TextEditingController _referalController = TextEditingController();
  String _referralLabelText = "Referral ID";
  final applinks =  AppLinks();
  @override
  void initState() {
    applinks.uriLinkStream.listen((uri){
      print('::::::::::::::::::::::::::===>${uri}');
    });
    ReferralService.getReferralId().then((id) {
      if (id != null && mounted) {
        setState(() {
          _referalController.text = id;
          _referralLabelText = "Referral ID (Auto-filled)";
        });
      }
    });
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return Consumer<AuthenticationProvider>(
      builder: (context, authProvider, _) {
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFf542b9), Color(0xFFf7689c)],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Card(
                    elevation: 20,
                    shadowColor: Colors.black.withOpacity(0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 400),
                      padding: const EdgeInsets.all(32.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Form(
                        key: authProvider.formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF667eea),
                                    Color(0xFF764ba2),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: const Icon(
                                Icons.person,
                                size: 40,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              authProvider.isLoginMode
                                  ? 'Welcome Back'
                                  : 'Create Account',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D3748),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              authProvider.isLoginMode
                                  ? 'Sign in to your account'
                                  : 'Sign up to get started',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 32),
                            CustomTextField(
                              controller: authProvider.usernameController,
                              label: 'Username',
                              hint: 'Enter your username',
                              icon: Icons.account_circle_outlined,
                              primaryColor:  Colors.pinkAccent,
                            ),
                            const SizedBox(height: 20),
                            if (!authProvider.isLoginMode) ...[
                              CustomTextField(
                                controller: authProvider.emailController,
                                label: 'Email',
                                icon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress,
                                primaryColor:  Colors.pinkAccent,
                              ),
                              const SizedBox(height: 20),
                              CustomTextField(
                                controller: authProvider.phoneController,
                                label: 'Phone Number',
                                icon: Icons.phone_outlined,
                                keyboardType: TextInputType.phone,
                                primaryColor:  Colors.pinkAccent,
                              ),
                              const SizedBox(height: 20),
                            ],
                            CustomTextField(
                              controller: authProvider.passwordController,
                              label: 'Password',
                              icon: Icons.lock_outline_rounded,
                              isPassword: true,
                              isVisible: authProvider.isPasswordVisible,
                              onToggleVisibility:
                              authProvider.togglePasswordVisibility,
                              primaryColor:  Colors.pinkAccent,
                            ),
                            const SizedBox(height: 20),
                            if (!authProvider.isLoginMode) ...[
                              CustomTextField(
                                controller:
                                authProvider.transaction_password,
                                label: 'Transaction Password',
                                icon: Icons.lock_outline_rounded,
                                isPassword: true,
                                isVisible:
                                authProvider.isConfirmPasswordVisible,
                                onToggleVisibility: authProvider
                                    .toggleConfirmPasswordVisibility,
                                primaryColor:  Colors.pinkAccent,
                              ),
                              const SizedBox(height: 20),
                              CustomTextField(
                                controller: _referalController,
                                label: _referralLabelText,
                                icon: Icons.lock_outline_rounded,
                                isPassword: false,
                                isVisible: true,
                                onToggleVisibility: () {},
                                primaryColor: Colors.pinkAccent,
                              ),

                              const SizedBox(height: 20),
                            ],
                            if (authProvider.isLoginMode)
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {},
                                  child: const Text(
                                    'Forgot Password?',
                                    style: TextStyle(
                                      color: Color(0xFF667eea),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            const SizedBox(height: 16),

                            SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: authProvider.isLoading
                                    ? null
                                    : () async {
                                  final result = await authProvider.submitForm(context);

                                  if (result != null) {
                                    if (authProvider.isLoginMode) {
                                      Utils.showSuccessSnackBar(
                                        context: context,
                                        message: "Login successful!",
                                      );
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => const MyBottomNavigationBar(),
                                        ),
                                      );
                                    } else {
                                      // ✅ Directly pass registration data to MyBottomNavigationBar
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => MyBottomNavigationBar(
                                            registeredUserData: result,
                                          ),
                                        ),
                                      );
                                    }
                                  }
                                },


                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.pinkAccent,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: authProvider.isLoading
                                    ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                                    : Text(
                                  authProvider.isLoginMode ? 'Sign In' : 'Sign Up',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),

                            ),






                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  authProvider.isLoginMode
                                      ? "Don't have an account? "
                                      : "Already have an account? ",
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                                TextButton(
                                  onPressed: authProvider.toggleAuthMode,
                                  child: Text(
                                    authProvider.isLoginMode
                                        ? 'Sign Up'
                                        : 'Sign In',
                                    style: const TextStyle(
                                      color: Color(0xFF667eea),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

}
