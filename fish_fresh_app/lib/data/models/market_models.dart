/// Fish marketplace: listings, shops and the AI freshness badge.
library;

import 'dart:math' as math;

import 'scan_result.dart';

double _d(dynamic v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0;

class AiCheck {
  final String status; // verified | not_fish
  final String species;
  final String speciesName;
  final double speciesConfidence;
  final bool unknownSpecies;
  final bool speciesMatch;
  final String freshness; // Fresh | Spoiled
  final double freshScore; // 0-100
  final double? shelfLifeDays;
  final String qualityGrade;
  final String message;
  final DateTime? checkedAt;

  AiCheck({
    required this.status,
    required this.species,
    required this.speciesName,
    required this.speciesConfidence,
    required this.unknownSpecies,
    required this.speciesMatch,
    required this.freshness,
    required this.freshScore,
    required this.shelfLifeDays,
    required this.qualityGrade,
    required this.message,
    required this.checkedAt,
  });

  bool get isVerified => status == 'verified';
  bool get isFresh => isVerified && freshness == 'Fresh';

  factory AiCheck.fromJson(Map<String, dynamic> j) => AiCheck(
    status: j['status'] ?? '',
    species: j['species'] ?? '',
    speciesName: j['species_name'] ?? '',
    speciesConfidence: _d(j['species_confidence']),
    unknownSpecies: j['unknown_species'] ?? false,
    speciesMatch: j['species_match'] ?? false,
    freshness: j['freshness'] ?? '',
    freshScore: _d(j['fresh_score']),
    shelfLifeDays: j['shelf_life_days'] == null
        ? null
        // Checks saved before December 2026 still say up to 7 days.
        : math.min(_d(j['shelf_life_days']), ShelfLifeData.maxFridgeHours / 24),
    qualityGrade: j['quality_grade'] ?? '',
    message: j['message'] ?? '',
    checkedAt: DateTime.tryParse(j['checked_at'] ?? '')?.toLocal(),
  );
}

class PriceCheck {
  final String label; // Great deal | Fair price | Above market
  final String level; // good | fair | high
  final int fairMin;
  final int fairMax;
  final int marketPrice;

  PriceCheck({
    required this.label,
    required this.level,
    required this.fairMin,
    required this.fairMax,
    required this.marketPrice,
  });

  factory PriceCheck.fromJson(Map<String, dynamic> j) => PriceCheck(
    label: j['label'] ?? '',
    level: j['level'] ?? 'fair',
    fairMin: _d(j['fair_min']).round(),
    fairMax: _d(j['fair_max']).round(),
    marketPrice: _d(j['market_price']).round(),
  );
}

class MarketListing {
  final String id;
  final String species;
  final String speciesName;
  final int pricePerKg;
  final double quantityKg;
  final String city;
  final String area;
  final String phone;
  final bool whatsapp;
  final String description;
  final String sellerName;
  final String? shopId;
  final String? shopName;
  final bool featured;
  final bool isDemo;
  final String status; // active | sold | expired
  final DateTime? createdAt;
  final DateTime? expiresAt;
  final String photoUrl; // path on the API server
  final AiCheck? aiCheck;
  final PriceCheck? priceCheck;
  final bool isMine;

  MarketListing({
    required this.id,
    required this.species,
    required this.speciesName,
    required this.pricePerKg,
    required this.quantityKg,
    required this.city,
    required this.area,
    required this.phone,
    required this.whatsapp,
    required this.description,
    required this.sellerName,
    required this.shopId,
    required this.shopName,
    required this.featured,
    required this.isDemo,
    required this.status,
    required this.createdAt,
    required this.expiresAt,
    required this.photoUrl,
    required this.aiCheck,
    required this.priceCheck,
    required this.isMine,
  });

  bool get fromShop => shopId != null;

  factory MarketListing.fromJson(Map<String, dynamic> j) => MarketListing(
    id: j['listing_id'] ?? '',
    species: j['species'] ?? '',
    speciesName: j['species_name'] ?? '',
    pricePerKg: _d(j['price_per_kg']).round(),
    quantityKg: _d(j['quantity_kg']),
    city: j['city'] ?? '',
    area: j['area'] ?? '',
    phone: j['phone'] ?? '',
    whatsapp: j['whatsapp'] ?? false,
    description: j['description'] ?? '',
    sellerName: j['seller_name'] ?? '',
    shopId: j['shop_id'],
    shopName: j['shop_name'],
    featured: j['featured'] ?? false,
    isDemo: j['is_demo'] ?? false,
    status: j['status'] ?? 'active',
    createdAt: DateTime.tryParse(j['created_at'] ?? '')?.toLocal(),
    expiresAt: DateTime.tryParse(j['expires_at'] ?? '')?.toLocal(),
    photoUrl: j['photo_url'] ?? '',
    aiCheck: j['ai_check'] == null ? null : AiCheck.fromJson(j['ai_check']),
    priceCheck: j['price_check'] == null
        ? null
        : PriceCheck.fromJson(j['price_check']),
    isMine: j['is_mine'] ?? false,
  );
}

class MarketShop {
  final String id;
  final String name;
  final String city;
  final String area;
  final String address;
  final double latitude;
  final double longitude;
  final String phone;
  final bool whatsapp;
  final String description;
  final String status; // pending | approved | rejected | suspended
  final bool isDemo;
  final bool premium;
  final int activeListings;
  final String rejectReason;
  final DateTime? createdAt;
  final String ownerEmail; // admin only
  final String ownerName; // admin only
  final List<String> cnicSides; // admin only: uploaded CNIC sides

  MarketShop({
    required this.id,
    required this.name,
    required this.city,
    required this.area,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.phone,
    required this.whatsapp,
    required this.description,
    required this.status,
    required this.isDemo,
    required this.premium,
    required this.activeListings,
    required this.rejectReason,
    required this.createdAt,
    required this.ownerEmail,
    required this.ownerName,
    this.cnicSides = const [],
  });

  bool get hasCnic => cnicSides.contains('front') && cnicSides.contains('back');

  factory MarketShop.fromJson(Map<String, dynamic> j) => MarketShop(
    id: j['shop_id'] ?? '',
    name: j['name'] ?? '',
    city: j['city'] ?? '',
    area: j['area'] ?? '',
    address: j['address'] ?? '',
    latitude: _d(j['latitude']),
    longitude: _d(j['longitude']),
    phone: j['phone'] ?? '',
    whatsapp: j['whatsapp'] ?? false,
    description: j['description'] ?? '',
    status: j['status'] ?? 'pending',
    isDemo: j['is_demo'] ?? false,
    premium: j['premium'] ?? false,
    activeListings: _d(j['active_listings']).round(),
    rejectReason: j['reject_reason'] ?? '',
    createdAt: DateTime.tryParse(j['created_at'] ?? '')?.toLocal(),
    ownerEmail: j['owner_email'] ?? '',
    ownerName: j['owner_name'] ?? '',
    cnicSides: [for (final s in (j['cnic_sides'] as List? ?? const [])) '$s'],
  );
}

class SellerLimits {
  final bool premium;
  final int? maxActive; // null = unlimited (Premium)
  final int listingDays;
  final int active;
  final int maxTop; // Top listings allowed (Premium: 2)
  final int top; // Top listings in use

  SellerLimits({
    required this.premium,
    required this.maxActive,
    required this.listingDays,
    required this.active,
    required this.maxTop,
    required this.top,
  });

  bool get unlimited => maxActive == null;
  bool get canAddTop => premium && top < maxTop;

  factory SellerLimits.fromJson(Map<String, dynamic> j) => SellerLimits(
    premium: j['premium'] ?? false,
    maxActive: j['max_active'] == null ? null : _d(j['max_active']).round(),
    listingDays: _d(j['listing_days']).round(),
    active: _d(j['active']).round(),
    maxTop: _d(j['max_top']).round(),
    top: _d(j['top']).round(),
  );
}

class MyMarket {
  final MarketShop? shop;
  final List<MarketListing> listings;
  final SellerLimits limits;

  /// Only an approved shop can post listings.
  final bool canList;

  MyMarket({
    required this.shop,
    required this.listings,
    required this.limits,
    required this.canList,
  });

  factory MyMarket.fromJson(Map<String, dynamic> j) => MyMarket(
    shop: j['shop'] == null ? null : MarketShop.fromJson(j['shop']),
    canList: j['can_list'] ?? false,
    listings: [
      for (final l in j['listings'] as List) MarketListing.fromJson(l),
    ],
    limits: SellerLimits.fromJson(j['limits']),
  );
}

class MarketAdminStats {
  final int pendingShops;
  final int approvedShops;
  final int activeListings;
  final int aiVerifiedListings;
  final int sellers;
  final int demoShops;

  MarketAdminStats({
    required this.pendingShops,
    required this.approvedShops,
    required this.activeListings,
    required this.aiVerifiedListings,
    required this.sellers,
    required this.demoShops,
  });

  factory MarketAdminStats.fromJson(Map<String, dynamic> j) => MarketAdminStats(
    pendingShops: _d(j['pending_shops']).round(),
    approvedShops: _d(j['approved_shops']).round(),
    activeListings: _d(j['active_listings']).round(),
    aiVerifiedListings: _d(j['ai_verified_listings']).round(),
    sellers: _d(j['sellers']).round(),
    demoShops: _d(j['demo_shops']).round(),
  );
}

/// Species the marketplace accepts (same ids as the AI model) plus "other".
const marketSpecies = <String, String>{
  'rohu': 'Rohu',
  'catla': 'Thaila',
  'mushka': 'Mushka',
  'surmai': 'Surmai',
  'palla': 'Palla',
  'trout': 'Trout',
  'sufaid_rohu': 'Silver Barb',
  'tilapia': 'Nile Tilapia',
  'sulemani': 'Sulemani',
  'pomfret': 'Poplet',
  'salmon': 'Atlantic Salmon',
  'anchovy': 'European Anchovy',
  'horsemackerel': 'Horse Mackerel',
  'other': 'Other fish',
};

const marketCities = ['Islamabad', 'Rawalpindi', 'Lahore', 'Karachi'];
