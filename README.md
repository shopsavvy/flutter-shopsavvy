# flutter_shopsavvy

[![pub package](https://img.shields.io/pub/v/flutter_shopsavvy.svg)](https://pub.dev/packages/flutter_shopsavvy)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

Flutter package for the [ShopSavvy Data API](https://shopsavvy.com/data). Includes an API client, data models, and ready-made widgets for product display and price comparison.

## Installation

```yaml
dependencies:
  flutter_shopsavvy: ^1.0.0
```

## Quick Start

```dart
import 'package:flutter_shopsavvy/flutter_shopsavvy.dart';

final client = ShopSavvyClient(apiKey: 'ss_live_your_api_key_here');

// Search for products
final products = await client.searchProducts('airpods pro', limit: 10);

// Get price comparison
final offers = await client.getCurrentOffers('012345678901');

// Browse deals
final deals = await client.getDeals(sort: 'hot', limit: 20);
```

Get your API key at [shopsavvy.com/data](https://shopsavvy.com/data).

## Client Methods

| Method | Description |
|--------|-------------|
| `searchProducts(query)` | Search products by keyword |
| `getProductDetails(identifier)` | Look up product by barcode, ASIN, URL, etc. |
| `getCurrentOffers(identifier)` | Get current retailer offers for a product |
| `getPriceHistory(identifier, startDate, endDate)` | Get historical pricing data |
| `getDeals(sort, category, ...)` | Browse current shopping deals |

## Widgets

### ProductCard

Material card showing product image, title, brand, and optional price.

```dart
ProductCard(
  product: myProduct,
  bestPrice: 199.99,
  onTap: () => Navigator.pushNamed(context, '/product/${myProduct.shopsavvy}'),
)
```

### PriceComparisonList

Displays retailer offers sorted by price with availability indicators.

```dart
PriceComparisonList(
  offers: productWithOffers.offers,
  onOfferTap: (offer) => launchUrl(Uri.parse(offer.url!)),
)
```

## Models

- `Product` -- Product details (title, brand, images, barcode, etc.)
- `Offer` -- Retailer offer (price, retailer, availability, URL)
- `ProductWithOffers` -- Product with nested offers
- `Deal` -- Shopping deal with grade, pricing, retailer, and votes
- `PriceHistoryEntry` -- Historical price data point

## Requirements

- Flutter >= 3.10.0
- Dart >= 3.0.0

## License

MIT
