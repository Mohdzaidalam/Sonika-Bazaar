// import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:rechargeapp/Utils/utils.dart';
import 'dart:convert';

import 'package:rechargeapp/api_model/MemberProfileDetailModel.dart';
import 'package:rechargeapp/meeso_view/dashboard/my_bottom_navigation_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api_model/MemberProfileDetailModel.dart';

class AuthenticationProvider with ChangeNotifier {

  bool _isLoginMode = true;
  bool _isLoading = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  String? _errorMessage;
  Map<String, dynamic>? _userData;
  bool get isAuthenticated => _userData != null;
  // API Base URL
  static const String baseUrl = 'https://sonikabazaar.in/api/member/';

  // Controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController refral_id = TextEditingController();
  final TextEditingController transaction_password = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController usernameController = TextEditingController(); // Added for API

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Getters
  bool get isLoginMode => _isLoginMode;
  bool get isLoading => _isLoading;
  bool get isPasswordVisible => _isPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;
  String? get errorMessage => _errorMessage;
  Map<String, dynamic>? get userData => _userData;

  // Toggle between login and signup
  void toggleAuthMode() {
    _isLoginMode = !_isLoginMode;
    clearForm();
    _clearError();
    notifyListeners();
  }

  void setLoginMode(bool isLogin) {
    _isLoginMode = isLogin;
    clearForm();
    _clearError();
    notifyListeners();
  }

  // Toggle password visibility
  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  // Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  // Clear error message
  void _clearError() {
    _errorMessage = null;
  }


  Future<void> _saveUserDataToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_data', jsonEncode(_userData));
  }

  // ✅ Load user data from SharedPreferences
  Future<void> loadUserDataFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userDataString = prefs.getString('user_data');
    if (userDataString != null) {
      _userData = jsonDecode(userDataString);
      notifyListeners();
    }
  }



  // Clear form
  void clearForm() {
    emailController.clear();
    passwordController.clear();
    transaction_password.clear();
    nameController.clear();
    phoneController.clear();
    usernameController.clear();
    _isPasswordVisible = false;
    _isConfirmPasswordVisible = false;
    _clearError();
  }



  Future<bool> _loginUser(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('${baseUrl}login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'username': username, 'password': password}),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['status'] == true) {
        print(response.body.toString());
        _userData = responseData['data'];

        // Store ID in SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_id', _userData!['id'].toString());
        await prefs.setString('username', _userData!['id'].toString());
        await _saveUserDataToPrefs();
        await memberProfileData();
        // Clear error message on successful login
        _errorMessage = null;
        notifyListeners();
        return true;
      } else {
        _errorMessage = responseData['message'] ?? 'Login failed';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  Future<Map<String, dynamic>?> _registerUser(
      BuildContext context,
      String username,
      String email,
      String mobile,
      String password,
      String transactionPassword,
      String referralId,
      ) async {
    final requestBody = {
      'name': username,
      'email': email,
      'mobile': mobile,
      'password': password,
      'transaction_password': transactionPassword,
      'referral_id': referralId,
    };

    try {
      final response = await http.post(
        Uri.parse('${baseUrl}register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(requestBody),
      );

      final responseData = jsonDecode(response.body);

      if (response.statusCode == 200 && responseData['status'] == true) {
        final data = responseData['data'];
        final userCode = data['user_code'];
        final name = data['name'];
        final email = data['email'];
        final password = data['password'];

        // Attempt auto-login after registration
        final loginSuccess = await _loginUser(userCode, password);

        if (loginSuccess) {
          memberProfileData();
          // Clear error message on successful registration and login
          _errorMessage = null;
          notifyListeners();

          // Return user details for the alert dialog
          return {
            'name': name,
            'email': email,
            'user_code': userCode, // Include user code if needed
          };
        } else {
          _errorMessage = 'Registration succeeded, but auto-login failed. Please login manually.';
          notifyListeners();
          return null;
        }
      } else {
        _errorMessage = responseData['message'] ?? 'Registration failed';
        notifyListeners();
        return null;
      }
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
      notifyListeners();
      return null;
    }
  }


  Future<Map<String, dynamic>?> submitForm(BuildContext context) async {
    _errorMessage = null;
    _isLoading = true;
    notifyListeners();

    try {
      if (_isLoginMode) {
        final loginSuccess = await _loginUser(
          usernameController.text.trim(),
          passwordController.text.trim(),
        );

        if (loginSuccess) {
          Utils.showSuccessSnackBar(
            context: context,
            message: "Login successful!",
          );
          return {}; // means success
        } else {
          Utils.showErrorSnackBar(
            context: context,
            message: _errorMessage ?? "Login failed",
          );
          return null;
        }
      } else {
        final result = await _registerUser(
          context,
          usernameController.text.trim(),
          emailController.text.trim(),
          phoneController.text.trim(),
          passwordController.text.trim(),
          transaction_password.text.trim(),
          refral_id.text.trim(),
        );

        if (result != null) {
          Utils.showSuccessSnackBar(
            context: context,
            message: "Registration successful!",
          );
          return result; // means success
        } else {
          Utils.showErrorSnackBar(
            context: context,
            message: _errorMessage ?? "Registration failed",
          );
          return null;
        }
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  // Logout method
  void logout() {
    _userData = null;
    clearForm();
    notifyListeners();
  }



  // Check if user is logged in
  bool get isLoggedIn => _userData != null;

  // Get user name
  String? get userName => _userData?['name'];

  // Get user code
  String? get userCode => _userData?['user_code'];

  // Get FCM token
  String? get fcmToken => _userData?['fcm_token'];

  @override
  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    transaction_password.dispose();
    nameController.dispose();
    phoneController.dispose();
    usernameController.dispose();
    super.dispose();
  }

  MemberProfileDetailsModel? _memberProfileDetailsModel;
  MemberProfileDetailsModel? get memberProfileDetailsModel => _memberProfileDetailsModel;

  Future<void> memberProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');
    final url = "${baseUrl}profile/$userId";
    print(url);
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      print(response.body.toString());
      final Map<String, dynamic> decoded = json.decode(response.body);
      _memberProfileDetailsModel = MemberProfileDetailsModel.fromJson(decoded);
      final userCode = _memberProfileDetailsModel!.data!.user!.userCode;

      // ✅ Save userCode to SharedPreferences
      await prefs.setString('user_codePC', userCode!);
      notifyListeners();
    } else {
      _errorMessage = 'Failed to load profile data';
      notifyListeners();
    }
  }

  Future<void> memberProfileEdit(
      BuildContext context,
      String username,
      String email,
      String mobile,
      String password,
      ) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');
    final url = "${baseUrl}update/profile";
    print(url);


    var body = {
      "user_id": userId,
      "name": username,
      "mobile": mobile,
      "email": email,
    };

    final response = await http.post(Uri.parse(url), body: body);

    if (response.statusCode == 200) {
      print(response.body.toString());
      memberProfileData();
      notifyListeners();
      Utils.showSuccessSnackBar(context: context, message: "Profile updated successfully");

      Get.to(MyBottomNavigationBar());
    } else {
      print(response.body.toString());
      _errorMessage = 'Failed to load profile data';
      notifyListeners();
      Utils.showErrorSnackBar(context: context, message: _errorMessage.toString());
    }
  }


}