import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

import '../../ui/core/constants.dart';
import '../models/market_models.dart';
import '../models/scan_result.dart';

class MarketApiException implements Exception {
  final String message;
  MarketApiException(this.message);
  @override
  String toString() => message;
}

/// Talks to /api/market/* (public browsing + the signed-in user's listings and shop).
class MarketplaceApiService {
  MarketplaceApiService._();
  static final MarketplaceApiService instance = MarketplaceApiService._();

  final String base = kIsWeb
      ? AppConstants.webApiUrl
      : AppConstants.defaultApiUrl;

  String photoUrl(MarketListing l) => '$base${l.photoUrl}';

  dynamic _decode(http.Response r) {
    dynamic body;
    try {
      body = jsonDecode(utf8.decode(r.bodyBytes));
    } catch (_) {}
    if (r.statusCode >= 200 && r.statusCode < 300) return body ?? {};
    final detail = body is Map ? body['detail'] : null;
    throw MarketApiException(
      '${detail ?? 'Request failed (HTTP ${r.statusCode})'}',
    );
  }

  Future<dynamic> _send(Future<http.Response> req, {int seconds = 40}) async {
    try {
      return _decode(await req.timeout(Duration(seconds: seconds)));
    } on MarketApiException {
      rethrow;
    } catch (e) {
      throw MarketApiException(
        'Could not reach the server. Please check your connection.',
      );
    }
  }

  Future<dynamic> _get(String path, [Map<String, String>? query]) =>
      _send(http.get(Uri.parse('$base$path').replace(queryParameters: query)));

  Future<dynamic> _post(
    String path,
    Map<String, dynamic> body, {
    int seconds = 40,
  }) => _send(
    http.post(
      Uri.parse('$base$path'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    ),
    seconds: seconds,
  );

  // ---------- browsing ----------

  Future<List<MarketListing>> fetchListings({
    String city = 'all',
    String species = 'all',
    bool verifiedOnly = false,
    String sort = 'featured',
    String userId = '',
    String shopId = '',
  }) async {
    final res = await _get('/api/market/listings', {
      'city': city,
      'species': species,
      'verified_only': '$verifiedOnly',
      'sort': sort,
      if (userId.isNotEmpty) 'user_id': userId,
      if (shopId.isNotEmpty) 'shop_id': shopId,
    });
    return [for (final l in res['listings'] as List) MarketListing.fromJson(l)];
  }

  Future<MarketListing> fetchListing(String id, {String userId = ''}) async =>
      MarketListing.fromJson(
        await _get('/api/market/listings/$id', {
          if (userId.isNotEmpty) 'user_id': userId,
        }),
      );

  Future<List<MarketShop>> fetchShops({String city = 'all'}) async {
    final res = await _get('/api/market/shops', {'city': city});
    return [for (final s in res['shops'] as List) MarketShop.fromJson(s)];
  }

  Future<(MarketShop, List<MarketListing>)> fetchShop(
    String id, {
    String userId = '',
  }) async {
    final res = await _get('/api/market/shops/$id', {
      if (userId.isNotEmpty) 'user_id': userId,
    });
    return (
      MarketShop.fromJson(res['shop']),
      [for (final l in res['listings'] as List) MarketListing.fromJson(l)],
    );
  }

  // ---------- selling ----------

  Future<MarketListing> createListing({
    required String userId,
    required String species,
    required int pricePerKg,
    required double quantityKg,
    required String description,
    required bool verifyWithAi,
    bool top = false,
    required Uint8List photo,
    required String filename,
  }) async {
    final req =
        http.MultipartRequest('POST', Uri.parse('$base/api/market/listings'))
          ..fields.addAll({
            'user_id': userId,
            'species': species,
            'price_per_kg': '$pricePerKg',
            'quantity_kg': '$quantityKg',
            'description': description,
            'verify_with_ai': '$verifyWithAi',
            'top': '$top',
          })
          ..files.add(
            http.MultipartFile.fromBytes('file', photo, filename: filename),
          );
    try {
      final streamed = await req.send().timeout(const Duration(seconds: 60));
      return MarketListing.fromJson(
        _decode(await http.Response.fromStream(streamed)),
      );
    } on MarketApiException {
      rethrow;
    } catch (_) {
      throw MarketApiException(
        'Could not reach the server. Please check your connection.',
      );
    }
  }

  /// A buyer checks a listed fish with the AI. The result is for this user
  /// only (saved in their scan history when logged in), never on the listing.
  Future<(ScanResponse, bool)> buyerCheck(
    String listingId,
    String userId,
  ) async {
    final res = await _post('/api/market/listings/$listingId/buyer-check', {
      'user_id': userId,
    }, seconds: 60);
    return (
      ScanResponse.fromJson(res['scan'] as Map<String, dynamic>),
      res['saved_to_history'] == true,
    );
  }

  /// The listing photo, for showing it on the scan result screen.
  Future<Uint8List?> fetchPhoto(MarketListing l) async {
    try {
      final r = await http
          .get(Uri.parse(photoUrl(l)))
          .timeout(const Duration(seconds: 20));
      return r.statusCode == 200 ? r.bodyBytes : null;
    } catch (_) {
      return null;
    }
  }

  /// The seller's own check: saves the AI result as the listing's badge.
  Future<MarketListing> verifyWithAi(String listingId, String userId) async =>
      MarketListing.fromJson(
        await _post('/api/market/listings/$listingId/ai-check', {
          'user_id': userId,
        }, seconds: 60),
      );

  /// Premium shops: mark / unmark a listing as one of their 2 Top listings.
  Future<MarketListing> setTop(
    String listingId,
    String userId,
    bool top,
  ) async => MarketListing.fromJson(
    await _post('/api/market/listings/$listingId/top', {
      'user_id': userId,
      'top': top,
    }),
  );

  Future<void> setListingStatus(
    String listingId,
    String userId,
    String status,
  ) => _post('/api/market/listings/$listingId/status', {
    'user_id': userId,
    'status': status,
  });

  Future<MyMarket> fetchMine(String userId) async =>
      MyMarket.fromJson(await _get('/api/market/my', {'user_id': userId}));

  Future<MarketShop> applyForShop({
    required String userId,
    required String name,
    required String city,
    required String area,
    required String address,
    required double latitude,
    required double longitude,
    required String phone,
    required bool whatsapp,
    required String description,
    Uint8List? cnicFront,
    Uint8List? cnicBack,
  }) async {
    final req =
        http.MultipartRequest('POST', Uri.parse('$base/api/market/shops/apply'))
          ..fields.addAll({
            'user_id': userId,
            'name': name,
            'city': city,
            'area': area,
            'address': address,
            'latitude': '$latitude',
            'longitude': '$longitude',
            'phone': phone,
            'whatsapp': '$whatsapp',
            'description': description,
          });
    if (cnicFront != null) {
      req.files.add(
        http.MultipartFile.fromBytes(
          'cnic_front',
          cnicFront,
          filename: 'cnic_front.jpg',
        ),
      );
    }
    if (cnicBack != null) {
      req.files.add(
        http.MultipartFile.fromBytes(
          'cnic_back',
          cnicBack,
          filename: 'cnic_back.jpg',
        ),
      );
    }
    try {
      final streamed = await req.send().timeout(const Duration(seconds: 60));
      return MarketShop.fromJson(
        _decode(await http.Response.fromStream(streamed)),
      );
    } on MarketApiException {
      rethrow;
    } catch (_) {
      throw MarketApiException(
        'Could not reach the server. Please check your connection.',
      );
    }
  }
}
