/// Data models for ShopSavvy API responses.

/// Product details from ShopSavvy API.
class Product {
  final String title;
  final String shopsavvy;
  final String? brand;
  final String? category;
  final List<String>? images;
  final String? barcode;
  final String? amazon;
  final String? model;
  final String? mpn;
  final String? color;

  const Product({
    required this.title,
    required this.shopsavvy,
    this.brand,
    this.category,
    this.images,
    this.barcode,
    this.amazon,
    this.model,
    this.mpn,
    this.color,
  });

  /// First image URL, if available.
  String? get imageUrl => images?.isNotEmpty == true ? images!.first : null;

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      title: json['title'] as String? ?? '',
      shopsavvy: json['shopsavvy'] as String? ?? '',
      brand: json['brand'] as String?,
      category: json['category'] as String?,
      images: (json['images'] as List<dynamic>?)?.cast<String>(),
      barcode: json['barcode'] as String?,
      amazon: json['amazon'] as String?,
      model: json['model'] as String?,
      mpn: json['mpn'] as String?,
      color: json['color'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'shopsavvy': shopsavvy,
    if (brand != null) 'brand': brand,
    if (category != null) 'category': category,
    if (images != null) 'images': images,
    if (barcode != null) 'barcode': barcode,
    if (amazon != null) 'amazon': amazon,
    if (model != null) 'model': model,
    if (mpn != null) 'mpn': mpn,
    if (color != null) 'color': color,
  };
}

/// A retailer offer for a product.
class Offer {
  final String id;
  final String? retailer;
  final double? price;
  final String? currency;
  final String? availability;
  final String? condition;
  final String? url;
  final String? seller;
  final String? timestamp;

  const Offer({
    required this.id,
    this.retailer,
    this.price,
    this.currency,
    this.availability,
    this.condition,
    this.url,
    this.seller,
    this.timestamp,
  });

  factory Offer.fromJson(Map<String, dynamic> json) {
    return Offer(
      id: json['id'] as String? ?? '',
      retailer: json['retailer'] as String?,
      price: (json['price'] as num?)?.toDouble(),
      currency: json['currency'] as String?,
      availability: json['availability'] as String?,
      condition: json['condition'] as String?,
      url: json['URL'] as String?,
      seller: json['seller'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    if (retailer != null) 'retailer': retailer,
    if (price != null) 'price': price,
    if (currency != null) 'currency': currency,
    if (availability != null) 'availability': availability,
    if (condition != null) 'condition': condition,
    if (url != null) 'URL': url,
    if (seller != null) 'seller': seller,
    if (timestamp != null) 'timestamp': timestamp,
  };
}

/// Product with its current offers.
class ProductWithOffers extends Product {
  final List<Offer> offers;

  const ProductWithOffers({
    required super.title,
    required super.shopsavvy,
    super.brand,
    super.category,
    super.images,
    super.barcode,
    super.amazon,
    super.model,
    super.mpn,
    super.color,
    required this.offers,
  });

  factory ProductWithOffers.fromJson(Map<String, dynamic> json) {
    return ProductWithOffers(
      title: json['title'] as String? ?? '',
      shopsavvy: json['shopsavvy'] as String? ?? '',
      brand: json['brand'] as String?,
      category: json['category'] as String?,
      images: (json['images'] as List<dynamic>?)?.cast<String>(),
      barcode: json['barcode'] as String?,
      amazon: json['amazon'] as String?,
      model: json['model'] as String?,
      mpn: json['mpn'] as String?,
      color: json['color'] as String?,
      offers: (json['offers'] as List<dynamic>?)
              ?.map((e) => Offer.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

/// A shopping deal with expert grading.
class Deal {
  final String path;
  final String title;
  final String? subtitle;
  final String? description;
  final DealGrade grade;
  final DealPricing pricing;
  final DealRetailer retailer;
  final String url;
  final String? imageUrl;
  final DealVotes votes;
  final int commentCount;
  final String createdAt;

  const Deal({
    required this.path,
    required this.title,
    this.subtitle,
    this.description,
    required this.grade,
    required this.pricing,
    required this.retailer,
    required this.url,
    this.imageUrl,
    required this.votes,
    required this.commentCount,
    required this.createdAt,
  });

  factory Deal.fromJson(Map<String, dynamic> json) {
    return Deal(
      path: json['path'] as String? ?? '',
      title: json['title'] as String? ?? '',
      subtitle: json['subtitle'] as String?,
      description: json['description'] as String?,
      grade: DealGrade.fromJson(json['grade'] as Map<String, dynamic>? ?? {}),
      pricing: DealPricing.fromJson(json['pricing'] as Map<String, dynamic>? ?? {}),
      retailer: DealRetailer.fromJson(json['retailer'] as Map<String, dynamic>? ?? {}),
      url: json['url'] as String? ?? '',
      imageUrl: (json['image'] as Map<String, dynamic>?)?['url'] as String?,
      votes: DealVotes.fromJson(json['votes'] as Map<String, dynamic>? ?? {}),
      commentCount: json['comment_count'] as int? ?? 0,
      createdAt: json['created_at'] as String? ?? '',
    );
  }
}

class DealGrade {
  final String letter;
  final String? suffix;
  final num value;

  const DealGrade({required this.letter, this.suffix, required this.value});

  String get display => '$letter${suffix ?? ''}';

  factory DealGrade.fromJson(Map<String, dynamic> json) {
    return DealGrade(
      letter: json['letter'] as String? ?? '',
      suffix: json['suffix'] as String?,
      value: json['value'] as num? ?? 0,
    );
  }
}

class DealPricing {
  final double current;
  final double? original;
  final String currency;

  const DealPricing({required this.current, this.original, required this.currency});

  factory DealPricing.fromJson(Map<String, dynamic> json) {
    return DealPricing(
      current: (json['current'] as num?)?.toDouble() ?? 0,
      original: (json['original'] as num?)?.toDouble(),
      currency: json['currency'] as String? ?? 'USD',
    );
  }
}

class DealRetailer {
  final String name;

  const DealRetailer({required this.name});

  factory DealRetailer.fromJson(Map<String, dynamic> json) {
    return DealRetailer(name: json['name'] as String? ?? '');
  }
}

class DealVotes {
  final int upvotes;
  final int downvotes;
  final int score;

  const DealVotes({required this.upvotes, required this.downvotes, required this.score});

  factory DealVotes.fromJson(Map<String, dynamic> json) {
    return DealVotes(
      upvotes: json['upvotes'] as int? ?? 0,
      downvotes: json['downvotes'] as int? ?? 0,
      score: json['score'] as int? ?? 0,
    );
  }
}

/// Historical price entry.
class PriceHistoryEntry {
  final String date;
  final double price;
  final String availability;

  const PriceHistoryEntry({
    required this.date,
    required this.price,
    required this.availability,
  });

  factory PriceHistoryEntry.fromJson(Map<String, dynamic> json) {
    return PriceHistoryEntry(
      date: json['date'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0,
      availability: json['availability'] as String? ?? '',
    );
  }
}
