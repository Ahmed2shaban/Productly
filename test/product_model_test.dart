import 'package:flutter_test/flutter_test.dart';
import 'package:productly/models/product_model.dart';

void main() {
  test('ProductModel.fromJson parses a DummyJSON product', () {
    final product = ProductModel.fromJson({
      'id': 1,
      'title': 'Wireless Headphones',
      'description': 'High-quality wireless headphones.',
      'price': 109.99,
      'rating': 4.5,
      'stock': 20,
      'brand': 'TechPro',
      'category': 'mobile-accessories',
      'thumbnail': 'https://example.com/thumb.png',
      'images': ['https://example.com/1.png'],
      'reviews': [
        {'rating': 5},
        {'rating': 4},
      ],
    });

    expect(product.title, 'Wireless Headphones');
    expect(product.price, 109.99);
    expect(product.rating, 4.5);
    expect(product.brand, 'TechPro');
    expect(product.reviewsCount, 2);
    expect(product.isInStock, isTrue);
    expect(product.imageUrl, 'https://example.com/1.png');
  });

  test('ProductModel.fromJson handles a missing brand', () {
    final product = ProductModel.fromJson({
      'id': 2,
      'title': 'No Brand Product',
      'price': 10,
      'rating': 3,
      'stock': 0,
    });

    expect(product.brand, 'Unknown');
    expect(product.isInStock, isFalse);
    expect(product.reviewsCount, 0);
  });
}

