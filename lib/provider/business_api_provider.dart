import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;
import 'package:rechargeapp/Utils/utils.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../api_model/dashboard_data_model.dart';
import '../api_model/mobile_prepaid_model.dart';
import 'dart:convert';
import '../api_model/view_mobile_plans_model.dart';
import '../view/user_main_wallet/fund_request_screen.dart';
import '../view/user_main_wallet/my_pool_screen.dart';
import '../view/user_main_wallet/wallet_history_screen.dart';


class BusinessApiProvider with ChangeNotifier {
  // static const String baseUrl = 'https://demo.sonikabazaar.in/api/member/';
  static const String baseUrl = 'https://sonikabazaar.in/api/member/';
  OperatorResponse? _operatorResponse;
  OperatorResponse? get operatorResponse => _operatorResponse;

  ViewMobileRechargePlansModel? _viewMobilePlansModel;
  ViewMobileRechargePlansModel? get viewMobilePlansModel => _viewMobilePlansModel;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchMobilePrepaidData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('https://demo.sonikabazaar.in/api/member/operator-circle/41090'),
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        _operatorResponse = OperatorResponse.fromJson(jsonData);
      } else {
        _errorMessage = 'Error: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Exception: $e';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> viewMobilePlans({
    required String offerOperator,
    required String offerCircle,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final body = {
      "offerOperator": offerOperator,
      "offerCircle": offerCircle,
    };
print(body);
    try {
      final response = await http.post(
        Uri.parse('https://demo.sonikabazaar.in/api/member/operator-plans'),
        body: body,
      );

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        _viewMobilePlansModel = ViewMobileRechargePlansModel.fromJson(jsonData);
        print(response.body.toString());
        return true;
      } else {
        print(response.body.toString());
        _errorMessage = 'Error: ${response.statusCode}';
        return false;
      }
    } catch (e) {
      _errorMessage = 'Exception: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  DashBoardDataModel? _dashBoardDataModel;
  DashBoardDataModel? get dashBoardDataModel => _dashBoardDataModel;
  Future<void> fetchDashboardData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id');

      if (userId == null) {
        _errorMessage = 'User ID not found. Please login again.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final url = "${baseUrl}dashboard/$userId";
      print(url);
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        print("dASDBOARD"+response.body.toString());
        final Map<String, dynamic> decoded = json.decode(response.body);
        _dashBoardDataModel = DashBoardDataModel.fromJson(decoded);

        _errorMessage = null;
      } else {
        print("dASDBOARD"+response.body.toString());
        _errorMessage = 'Failed to load dashboard data. Status: ${response.statusCode}';
      }
    } catch (e) {
      _errorMessage = 'Network error: ${e.toString()}';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  Future<Map<String, dynamic>> topupWalletPg(String amount) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id') ?? '';

    final response = await http.post(
      Uri.parse('${baseUrl}wallet-topup'),
      body: {
        'user_id': userId,
        'amount': amount,
      },


    );

    if(response.statusCode == 200 || response.statusCode == 201 ){
      print(response.body.toString());
    }else{
      print(response.body.toString());
    }

    final data = jsonDecode(response.body);
    return data;
  }

  Future<Map<String, dynamic>> fetchPgHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id') ?? '';

    final response = await http.get(
      Uri.parse('${baseUrl}pg-history/$userId'),
    );

    final data = jsonDecode(response.body);
    return data;
  }

  Future<Map<String, dynamic>> walletTransfer({
    required String memberId,
    required String amount,
    required String transactionPassword,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id') ?? '';

    final body = {
      'member_id': memberId,
      'user_id': userId,
      'amount': amount,
      'transaction_password': transactionPassword,
    };

    final url = Uri.parse('${baseUrl}wallet-transfer');

    final response = await http.post(
      url,
      body: body,
    );

    print("REQUEST BODY: $body");
    print("STATUS CODE: ${response.statusCode}");
    print("RESPONSE BODY: ${response.body}");

    if (response.statusCode == 200) {
      try {
        return jsonDecode(response.body);
      } catch (e) {
        return {"status": false, "message": "Invalid JSON response"};
      }
    } else {
      return {
        "status": false,
        "message": "Something went wrong. Status: ${response.statusCode}"
      };
    }
  }

  bool _isLoadingFundRequest = false;
  String? _fundRequestError;
  List<FundRequestModel> _fundRequests = [];

  bool get isLoadingFundRequest => _isLoadingFundRequest;
  String? get fundRequestError => _fundRequestError;
  List<FundRequestModel> get fundRequests => _fundRequests;

  Future<void> fetchFundRequests() async {
    _isLoadingFundRequest = true;
    _fundRequestError = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('user_id');

      if (userId == null) {
        _fundRequestError = 'User ID not found. Please login again.';
        _isLoadingFundRequest = false;
        notifyListeners();
        return;
      }

      final url = "${baseUrl}get-request-wallet/$userId";
      print("Fetching Fund Requests: $url");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body) as Map<String, dynamic>;
        final data = decoded['data'] as List;

        _fundRequests =
            data.map((item) => FundRequestModel.fromList(item)).toList();
      } else {
        _fundRequestError =
        "Failed to load fund requests. Status: ${response.statusCode}";
      }
    } catch (e) {
      _fundRequestError = "Network error: ${e.toString()}";
    } finally {
      _isLoadingFundRequest = false;
      notifyListeners();
    }
  }




  Future<bool> addFundRequest({
    required String amount,
    required String txnId,
    required File screenshot,
    required BuildContext context,
  }) async {
    _isLoadingFundRequest = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');
    final url = Uri.parse("${baseUrl}add-request");

    try {
      var request = http.MultipartRequest("POST", url);
      request.fields['user_id'] = userId!;
      request.fields['amount'] = amount;
      request.fields['txnID'] = txnId;

      request.files.add(
        await http.MultipartFile.fromPath(
          'payment_screenshot',
          screenshot.path,
        ),
      );

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);

      // ✅ Always log raw response first
      print("➡️ API Request URL: $url");
      print("📤 Sent Fields: ${request.fields}");
      print("📤 Sent File: ${screenshot.path}");
      print("⬅️ Response Status Code: ${response.statusCode}");
      print("⬅️ Response Body: ${responseData.body}");

      if (response.statusCode == 200) {
        final data = json.decode(responseData.body);

        final String message = data["message"]?.toString() ?? "Something went wrong";

        if (data["status"] == true) {
          await fetchFundRequests(); // refresh list
          Utils.showSuccessSnackBar(context: context, message: message);
          return true;
        } else {
          Utils.showErrorSnackBar(context: context, message: message);
        }
      } else {
        Utils.showErrorSnackBar(
          context: context,
          message: "Server error: ${response.statusCode}",
        );
      }
    } catch (e) {
      print("❌ Exception: $e");
      Utils.showErrorSnackBar(
        context: context,
        message: "Error: $e",
      );
    } finally {
      _isLoadingFundRequest = false;
      notifyListeners();
    }
    return false;
  }


  List<WalletHistoryModel> _walletHistory = [];
  List<WalletHistoryModel> get walletHistory => _walletHistory;

  Future<void> fetchWalletHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse('${baseUrl}wallet-history/$userId');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data["status"] == true) {
          _walletHistory = (data["message"] as List)
              .map((json) => WalletHistoryModel.fromJson(json))
              .toList();
        } else {
          _walletHistory = [];
        }
      } else {
        _walletHistory = [];
      }
    } catch (e) {
      print("Error fetching wallet history: $e");
      _walletHistory = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }


  List<dynamic> _commissionWalletHistory = [];
  List<dynamic> get commissionWalletHistory => _commissionWalletHistory;
  Future<void> fetchCommissionWalletHistory() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString("user_id") ?? "41023"; // fallback
      final url = Uri.parse("${baseUrl}comm-wallet-history/$userId");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data["status"] == true || data["status"] == false) {
          print(response.body);
          _commissionWalletHistory = List<Map<String, dynamic>>.from(data["message"]);
        } else {

          print(response.body);
          _errorMessage = "Unexpected response";
        }
      } else {
        _errorMessage = "Server Error: ${response.statusCode}";
      }
    } catch (e) {
      _errorMessage = "Error: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Commission Wallet Transfer
  Future<bool> transferCommissionWallet({
    required String amount,
    required String txnPassword,
    required String description,
    required BuildContext context,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString("user_id") ?? "41023";
      final url = Uri.parse("${baseUrl}commission-transfer");

      final response = await http.post(url, body: {
        "user_id": userId,
        "amount": amount,
        "transaction_password": txnPassword,
        "description": description,
      });

      final data = json.decode(response.body);
      final String message = data["message"] ?? "Something went wrong";

      if (data["status"] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("✅ $message"), backgroundColor: Colors.green),
        );
        print(response.body);
        await fetchCommissionWalletHistory();
        return true;
      } else {
        print(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ $message"), backgroundColor: Colors.red),
        );
        return false;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("⚠️ Error: $e"), backgroundColor: Colors.red),
      );
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  bool _isLoadingPointWallet = false;
  String? _pointWalletError;
  List<dynamic> _pointWalletHistory = [];

  bool get isLoadingPointWallet => _isLoadingPointWallet;
  String? get pointWalletError => _pointWalletError;
  List<dynamic> get pointWalletHistory => _pointWalletHistory;
  Future<void> fetchPointWalletHistory() async {
    _isLoadingPointWallet = true;
    _pointWalletError = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString("user_id") ?? "41023"; // fallback
      final url = Uri.parse("${baseUrl}point-wallet-history/$userId");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data["status"] == true || data["status"] == false) {
          _pointWalletHistory =
          List<Map<String, dynamic>>.from(data["message"]);
          print(response.body);
        } else {
          print(response.body);
          _pointWalletError = "Unexpected response format";
        }
      } else {
        _pointWalletError = "Server Error: ${response.statusCode}";
      }
    } catch (e) {
      _pointWalletError = "Error: $e";
    } finally {
      _isLoadingPointWallet = false;
      notifyListeners();
    }
  }


  String? _message;

  String? get message => _message;

  Future<bool> applyKyc({
    required String accountName,
    required String accountNumber,
    required String ifsc,
    required String bankName,
    required String dob,
    required String aadharNo,
    required String mobileNo,
    required File kycFrontImage,
    required File kycBackImage,
    required File pancardImage,
  }) async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString("user_id") ?? "   ";

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('${baseUrl}member-kyc'),
      );

      request.fields['user_id'] = userId;
      request.fields['account_name'] = accountName;
      request.fields['account_number'] = accountNumber;
      request.fields['ifsc'] = ifsc;
      request.fields['bank_name'] = bankName;
      request.fields['dob'] = dob;
      request.fields['aadhar_no'] = aadharNo;
      request.fields['mobile_no'] = mobileNo;

      request.files.add(await http.MultipartFile.fromPath('Kyc_front_image', kycFrontImage.path));
      request.files.add(await http.MultipartFile.fromPath('Kyc_back_image', kycBackImage.path));
      request.files.add(await http.MultipartFile.fromPath('pancard_image', pancardImage.path));

      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      print("🔹 Status Code: ${response.statusCode}");
      print("🔹 Raw Response Body: $responseBody");

      var data = json.decode(responseBody);
      print("🔹 Parsed JSON Response: $data");

      if (response.statusCode == 200 && data['status'] == true) {
        _message = data['message'];
        print("✅ Success Message: $_message");
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _message = data['message'] ?? "Something went wrong";
        print("⚠️ Error Message: $_message");
      }
    } catch (e) {
      _message = e.toString();
      print("❌ Exception: $_message");
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }
  Future<String> _getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("user_id") ?? "41023";
  }

  Future<List<dynamic>> fetchDirectDownline() async {
    final userId = await _getUserId();
    final url = Uri.parse("${baseUrl}direct-downline/$userId");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['message']['directDownlineList'] ?? [];
    } else {
      throw Exception("Failed to load direct downline");
    }
  }

  Future<List<dynamic>> fetchDirectActive() async {
    final userId = await _getUserId();
    final url = Uri.parse("${baseUrl}direct-active/$userId");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['message']['directDownlineList'] ?? [];
    } else {
      throw Exception("Failed to load direct active");
    }
  }

  Future<List<dynamic>> fetchDirectDeactive() async {
    final userId = await _getUserId();
    final url = Uri.parse("${baseUrl}direct-deactive/$userId");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['message']['directDownlineList'] ?? [];
    } else {
      throw Exception("Failed to load direct deactive");
    }
  }

  Future<List<dynamic>> fetchTotalDownline() async {
    final userId = await _getUserId();
    final url = Uri.parse("${baseUrl}total-downline/$userId");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['message']['levelWiseMember'] ?? [];
    } else {
      throw Exception("Failed to load total downline");
    }
  }

  Future<List<dynamic>> fetchTotalActive() async {
    final userId = await _getUserId();
    final url = Uri.parse("${baseUrl}total-active/$userId");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['message']['directDownlineList'] ?? [];
    } else {
      throw Exception("Failed to load total active");
    }
  }




  Future<List<dynamic>> fetchTotalDownlineDetail({required int level}) async {
    final userId = await _getUserId();
    final uri = Uri.parse("${baseUrl}total-downline-all?id=$userId&level=$level");
        // .replace(queryParameters: {"Id": userId, "level": level.toString()});

    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      print(response.body);
      if (jsonData['status'] == true) {
        print(response.body);
        return List<Map<String, dynamic>>.from(jsonData['message']['directDownlineList']);
      }
    }else{
      print(response.body);
    }
    throw Exception("Failed to fetch total downline detail");
  }
  Future<List<dynamic>> fetchTotalDeactive() async {
    final userId = await _getUserId();
    final response = await http.get(Uri.parse("${baseUrl}total-deactive/$userId"));
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (jsonData['status'] == true) {
        return List<Map<String, dynamic>>.from(jsonData['message']['directDownlineList']);
      }
    }
    throw Exception("Failed to fetch total deactive downline");
  }


  Future<Map<String, dynamic>> getRankWiseList() async {
    final url = Uri.parse("${baseUrl}rank-wise-downline");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load rank list");
    }
  }

  Future<Map<String, dynamic>> getRankTeamList({
    required String rankId,
  }) async {
    final userId = await _getUserId();
    final url = Uri.parse("${baseUrl}all-rank-downline?id=$userId&rank_id=$rankId");
    print(url);
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load team data");
    }
  }



  List<Map<String, dynamic>> _packageList = [];
  List<Map<String, dynamic>> get packageList => _packageList;

  Future<void> fetchPinList() async {
    _isLoading = true;
    notifyListeners();
    final userId = await _getUserId();
    try {
      final url = Uri.parse("${baseUrl}pin-list/$userId");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data["status"] == true) {
          _packageList =
          List<Map<String, dynamic>>.from(data["message"]["packageList"]);
        } else {
          _packageList = [];
        }
      } else {
        _packageList = [];
      }
    } catch (e) {
      _packageList = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  /// POST: Pin Request
  Future<bool> sendPinRequest({
    required String packageId,
    required String tokenNumber,
    required String amount,

  }) async {
    _isLoading = true;
    notifyListeners();
    final userId = await _getUserId();
    try {
      final url = Uri.parse("${baseUrl}pin-request");
      final response = await http.post(
        url,
        body: {
          "package_id": packageId,
          "token_number": tokenNumber,
          "amount": amount,
          "user_id": userId,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _message = data["message"];
        print(response.body);
        return data["status"] == true;
      }else{
        print(response.body);
      }
    } catch (e) {
      _message = "Something went wrong";
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }


  bool isLoadings = false;
  String? errorMessages;
  List<dynamic> packages = [];
  double walletBalance = 0;
  String? memberId;

  Future<void> fetchUpgradeData() async {
    isLoadings = true;
    notifyListeners();
    final userId = await _getUserId();
    try {
      final url = Uri.parse("${baseUrl}get-upgrade/$userId");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data["status"] == true) {
          packages = data["message"]["data"]["packageList"];
          walletBalance = double.tryParse(
            data["message"]["data"]["wallet_balance"].toString(),
          ) ??
              0;
          memberId = data["message"]["data"]["member_current_package"];
          errorMessages = null;
        } else {
          errorMessages = "Failed to load upgrade data";
        }
      } else {
        errorMessages = "Server error: ${response.statusCode}";
      }
    } catch (e) {
      errorMessages = "Error: $e";
    } finally {
      isLoadings = false;
      notifyListeners();
    }
  }


  Future<bool> upgrade({
    required int upgradeBy, // 1 = Pin, 2 = Wallet
    required String packageId,
    required String memberID,
    String? pinToken,
    required BuildContext context, // ✅ add context for showing snackbars
  }) async {
    isLoadings = true;
    notifyListeners();
    try {
      final url = Uri.parse("${baseUrl}upgrade");
      final userId = await _getUserId();

      final response = await http.post(
        url,
        body: {
          "upgrade_by": upgradeBy.toString(),
          "package_id": packageId,
          "memberID": memberID,
          "user_id": userId,
          if (upgradeBy == 1 && pinToken != null) "Token": pinToken,
        },
      );

      final data = json.decode(response.body);

      // 🔹 Print raw response
      print("RAW RESPONSE: ${response.body}");

      // 🔹 Pretty print JSON
      const JsonEncoder encoder = JsonEncoder.withIndent('  ');
      final pretty = encoder.convert(data);
      print("DECODED RESPONSE:\n$pretty");

      // 🔹 Get message from API
      final String message = data["message"]?.toString() ?? "Something went wrong";

      isLoadings = false;
      notifyListeners();

      if (data["status"] == true) {
        Utils.showSuccessSnackBar(context: context, message: message);
        return true;
      } else {
        Utils.showErrorSnackBar(context: context, message: message);
        return false;
      }
    } catch (e) {
      isLoadings = false;
      notifyListeners();
      print("ERROR: $e");
      Utils.showErrorSnackBar(context: context, message: "Error: $e");
      return false;
    }
  }

  Future<List<PoolLevel>> fetchPoolLevels() async {
    final userId = await _getUserId();
    final response = await http.get(Uri.parse(baseUrl+"pool-Level/"+userId));

    if (response.statusCode == 200) {
      final jsonResponse = json.decode(response.body);
      final List<dynamic> list =
          jsonResponse['message']['data']['levelList'] ?? [];
      print(response.body.toString());
      return list.map((e) => PoolLevel.fromJson(e)).toList();
    } else {
      print(response.body.toString());
      throw Exception('Failed to load pool data');
    }
  }
}


