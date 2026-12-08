import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../../core/error/exceptions.dart';
import '../models/catalog_model.dart';
import '../models/product_details_model.dart';

/// Comunică direct cu API-ul REST (HTTP GET + decodare JSON).
class ProductRemoteDataSource {
  static const defaultBaseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v1';

  final http.Client _client;
  final String baseUrl;

  /// Serverul e pe un plan gratuit (cold start de zeci de secunde).
  final Duration timeout;

  ProductRemoteDataSource(
    this._client, {
    this.baseUrl = defaultBaseUrl,
    this.timeout = const Duration(seconds: 60),
  });

  Future<CatalogModel> fetchCatalog() async =>
      CatalogModel.fromJson(await _getJson('/feed'));

  Future<ProductDetailsModel> fetchProductDetails() async =>
      ProductDetailsModel.fromJson(await _getJson('/feed/details'));

  Future<Map<String, dynamic>> _getJson(String path) async {
    final http.Response response;
    try {
      response = await _client
          .get(Uri.parse('$baseUrl$path'),
              headers: const {'Accept': 'application/json'})
          .timeout(timeout);
    } on TimeoutException {
      throw const RequestTimeoutException();
    } on SocketException {
      throw const NetworkException();
    } on http.ClientException {
      throw const NetworkException();
    }

    if (response.statusCode != 200) throw ServerException(response.statusCode);

    try {
      return jsonDecode(utf8.decode(response.bodyBytes))
          as Map<String, dynamic>;
    } catch (e) {
      throw ParseException('$e');
    }
  }
}
