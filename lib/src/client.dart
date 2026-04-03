import 'dart:convert';
import 'package:http/http.dart' as http;
import 'models.dart';

/// Client for the ShopSavvy Data API.
///
/// Provides async methods for product search, price comparison,
/// price history, and deal discovery.
///
/// Get your API key at https://shopsavvy.com/data
///
/// ```dart
/// final client = ShopSavvyClient(apiKey: 'ss_live_your_api_key_here');
///
/// final products = await client.searchProducts('airpods pro');
/// final offers = await client.getCurrentOffers('012345678901');
/// final deals = await client.getDeals();
/// ```
class ShopSavvyClient {
  final String apiKey;
  final String baseUrl;
  final Duration timeout;
  final http.Client _httpClient;

  static const String _version = '1.0.0';

  ShopSavvyClient({
    required this.apiKey,
    this.baseUrl = 'https://api.shopsavvy.com/v1',
    this.timeout = const Duration(seconds: 30),
    http.Client? httpClient,
  })  : assert(apiKey.isNotEmpty, 'API key is required. Get one at https://shopsavvy.com/data'),
        assert(
          apiKey.startsWith('ss_live_') || apiKey.startsWith('ss_test_'),
          'Invalid API key format. API keys should start with ss_live_ or ss_test_',
        ),
        _httpClient = httpClient ?? http.Client();

  Map<String, String> get _headers => {
    'Authorization': 'Bearer $apiKey',
    'Content-Type': 'application/json',
    'User-Agent': 'ShopSavvy-Flutter-SDK/$_version',
  };

  /// Search for products by keyword.
  Future<List<Product>> searchProducts(String query, {int? limit, int? offset}) async {
    final params = <String, String>{'q': query};
    if (limit != null) params['limit'] = limit.toString();
    if (offset != null) params['offset'] = offset.toString();

    final uri = Uri.parse('$baseUrl/products/search').replace(queryParameters: params);
    final response = await _get(uri);
    final data = response['data'] as List<dynamic>;
    return data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Look up product details by identifier (barcode, ASIN, URL, model number, etc.).
  Future<List<Product>> getProductDetails(String identifier) async {
    final uri = Uri.parse('$baseUrl/products').replace(queryParameters: {'ids': identifier});
    final response = await _get(uri);
    final data = response['data'] as List<dynamic>;
    return data.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Get current offers for a product across retailers.
  Future<List<ProductWithOffers>> getCurrentOffers(String identifier, {String? retailer}) async {
    final params = <String, String>{'ids': identifier};
    if (retailer != null) params['retailer'] = retailer;

    final uri = Uri.parse('$baseUrl/products/offers').replace(queryParameters: params);
    final response = await _get(uri);
    final data = response['data'] as List<dynamic>;
    return data.map((e) => ProductWithOffers.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Get price history for a product.
  Future<List<Map<String, dynamic>>> getPriceHistory(
    String identifier, {
    required String startDate,
    required String endDate,
    String? retailer,
  }) async {
    final params = <String, String>{
      'ids': identifier,
      'start_date': startDate,
      'end_date': endDate,
    };
    if (retailer != null) params['retailer'] = retailer;

    final uri = Uri.parse('$baseUrl/products/offers/history').replace(queryParameters: params);
    final response = await _get(uri);
    final data = response['data'] as List<dynamic>;
    return data.cast<Map<String, dynamic>>();
  }

  /// Browse current shopping deals.
  Future<List<Deal>> getDeals({
    String? sort,
    int? limit,
    int? offset,
    String? category,
    String? retailer,
    String? tag,
    String? grade,
  }) async {
    final params = <String, String>{};
    if (sort != null) params['sort'] = sort;
    if (limit != null) params['limit'] = limit.toString();
    if (offset != null) params['offset'] = offset.toString();
    if (category != null) params['category'] = category;
    if (retailer != null) params['retailer'] = retailer;
    if (tag != null) params['tag'] = tag;
    if (grade != null) params['grade'] = grade;

    final uri = Uri.parse('$baseUrl/deals').replace(
      queryParameters: params.isNotEmpty ? params : null,
    );
    final response = await _get(uri);
    final deals = response['deals'] as List<dynamic>;
    return deals.map((e) => Deal.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Map<String, dynamic>> _get(Uri uri) async {
    final response = await _httpClient.get(uri, headers: _headers).timeout(timeout);

    if (response.statusCode != 200) {
      final body = jsonDecode(response.body) as Map<String, dynamic>;
      throw ShopSavvyException(
        statusCode: response.statusCode,
        message: body['error'] as String? ?? 'HTTP ${response.statusCode}',
      );
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Close the underlying HTTP client.
  void dispose() {
    _httpClient.close();
  }
}

/// Exception thrown by ShopSavvyClient on API errors.
class ShopSavvyException implements Exception {
  final int statusCode;
  final String message;

  const ShopSavvyException({required this.statusCode, required this.message});

  @override
  String toString() => 'ShopSavvyException($statusCode): $message';
}
