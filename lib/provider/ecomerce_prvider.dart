import 'package:flutter/foundation.dart';
import 'package:http/http.dart'as http;
import 'dart:convert';
import 'package:flutter/material.dart';
import '../api_model/ecomerce_model/clothes_categories_model.dart';


class EcomerceProvider with ChangeNotifier {
  ClothesCategoriesModel? _categories;
  bool _isLoading = false;
  String? _error;

  ClothesCategoriesModel? get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final url = Uri.parse("https://sonikabazaar.in/api/member/category-list");
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print(response.body.toString());
        _categories = ClothesCategoriesModel.fromJson(data);
      } else {
        print(response.body.toString());
        _error = "Failed to load categories (Status ${response.statusCode})";
      }
    } catch (e) {
      _error = "Network error: $e";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
