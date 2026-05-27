import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:stock_dashboard/core/constants/api_constants.dart';
import 'package:stock_dashboard/data/models/crypto_asset.dart';

class CryptoRemoteDataSource {
  CryptoRemoteDataSource({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<CryptoAsset>> fetchMarkets() async {
    final response = await _client
        .get(Uri.parse(ApiConstants.marketsEndpoint))
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw Exception('Failed to load markets: ${response.statusCode}');
    }

    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((item) => CryptoAsset.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
