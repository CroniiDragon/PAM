import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_gemstore/data/models/models.dart';

void main() {
  test('products.json se parsează în modele', () {
    final json = jsonDecode(File('assets/data/products.json').readAsStringSync())
        as Map<String, dynamic>;
    final products = (json['products'] as List)
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
    final categories = (json['categories'] as List)
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList();

    expect(products.length, 8);
    expect(categories.length, 4);
    final p3 = products.firstWhere((p) => p.id == 'p003');
    expect(p3.hasDetails, isTrue);
    expect(p3.colors.length, 3);
    expect(p3.reviews.length, 2);
    expect(products.firstWhere((p) => p.id == 'p001').hasDetails, isFalse);
  });
}
