import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _baseUrl = 'https://dummyjson.com';

  Future<List<ProductModel>> fetchProducts() async {
    final uri = Uri.parse('$_baseUrl/products');

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load products (status code: ${response.statusCode})',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final productsJson = decoded['products'] as List<dynamic>? ?? const [];

    return productsJson
        .map(
          (product) => ProductModel.fromJson(product as Map<String, dynamic>),
        )
        .toList();
  }
}
