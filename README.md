# Productly — Flutter E-Commerce App

A simple e-commerce app built with Flutter, using the
[DummyJSON Products API](https://dummyjson.com/docs/products).

## Features

- Products screen with a `GridView` of product cards (image, title, price, rating)
- Search field that filters products by title, brand, or category
- Product details screen (image, title, description, price, rating, reviews
  count, brand, and stock)
- The details screen receives the selected `ProductModel` through its
  constructor — only one API request is made for the whole app

## Project structure

```
lib/
├── main.dart
├── core/
│   └── app_colors.dart
├── models/
│   └── product_model.dart        # ProductModel + fromJson
├── services/
│   └── api_service.dart          # ApiService (single GET request)
├── screens/
│   ├── products_screen.dart
│   └── product_details_screen.dart
└── widgets/
    ├── circle_icon_button.dart
    ├── detail_row.dart
    ├── product_card.dart
    ├── product_search_field.dart
    └── rating_badge.dart
```

## Run it

```bash
git clone https://github.com/Ahmed2shaban/Productly.git
cd Productly
flutter pub get
flutter run
```

## API

- `GET https://dummyjson.com/products?limit=100`
- Docs: https://dummyjson.com/docs/products
