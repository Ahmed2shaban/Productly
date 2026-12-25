import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product_model.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _baseUrl = 'https://dummyjson.com';

  static const List<String> _featuredCategories = [
    'mobile-accessories',
    'mens-shoes',
    'mens-watches',
    'sunglasses',
    'smartphones',
    'laptops',
    'tablets',
    'sports-accessories',
  ];

  Future<List<ProductModel>> fetchProducts() async {
    final uri = Uri.parse('$_baseUrl/products?limit=0');

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load products (status code: ${response.statusCode})',
      );
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    final productsJson = decoded['products'] as List<dynamic>? ?? const [];

    final products = productsJson
        .map(
          (product) => ProductModel.fromJson(product as Map<String, dynamic>),
        )
        .toList();

    return _featuredFirst(products);
  }

  List<ProductModel> _featuredFirst(List<ProductModel> products) {
    final featured = <ProductModel>[];
    final rest = <ProductModel>[];

    for (final category in _featuredCategories) {
      final inCategory = products
          .where((product) => product.category == category)
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
      featured.addAll(inCategory);
    }

    rest.addAll(
      products.where(
        (product) => !_featuredCategories.contains(product.category),
      ),
    );

    final ordered = <ProductModel>[];
    final queues = <String, List<ProductModel>>{
      for (final category in _featuredCategories)
        category:
            featured.where((product) => product.category == category).toList(),
    };

    var added = true;
    while (added) {
      added = false;
      for (final category in _featuredCategories) {
        final queue = queues[category]!;
        if (queue.isNotEmpty) {
          ordered.add(queue.removeAt(0));
          added = true;
        }
      }
    }

    return [...ordered, ...rest];
  }
}

