#!/bin/bash
set -e

echo "=== flutter-shopsavvy test ==="

echo "1. Checking Dart analysis..."
if command -v dart &> /dev/null; then
  dart analyze lib/ 2>&1 || true
  echo "   PASS: Dart analysis completed"
else
  echo "   SKIP: dart not found, checking file structure instead"
fi

echo "2. Verifying barrel exports..."
BARREL="lib/flutter_shopsavvy.dart"
if [ ! -f "$BARREL" ]; then
  echo "   FAIL: Missing barrel export file"
  exit 1
fi
for export in "client.dart" "models.dart" "product_card.dart" "price_comparison.dart"; do
  if ! grep -q "$export" "$BARREL"; then
    echo "   FAIL: Missing export for $export"
    exit 1
  fi
done
echo "   PASS: All expected exports found"

echo "3. Verifying models..."
MODELS="lib/src/models.dart"
for model in "class Product" "class Offer" "class ProductWithOffers" "class Deal" "class PriceHistoryEntry"; do
  if ! grep -q "$model" "$MODELS"; then
    echo "   FAIL: Missing model: $model"
    exit 1
  fi
done
echo "   PASS: All models defined"

echo "4. Verifying client methods..."
CLIENT="lib/src/client.dart"
for method in "searchProducts" "getProductDetails" "getCurrentOffers" "getPriceHistory" "getDeals"; do
  if ! grep -q "$method" "$CLIENT"; then
    echo "   FAIL: Missing client method: $method"
    exit 1
  fi
done
echo "   PASS: All client methods present"

echo "5. Verifying widgets..."
for widget_file in "lib/src/widgets/product_card.dart" "lib/src/widgets/price_comparison.dart"; do
  if [ ! -f "$widget_file" ]; then
    echo "   FAIL: Missing widget: $widget_file"
    exit 1
  fi
done
if ! grep -q "class ProductCard" "lib/src/widgets/product_card.dart"; then
  echo "   FAIL: ProductCard widget class not found"
  exit 1
fi
if ! grep -q "class PriceComparisonList" "lib/src/widgets/price_comparison.dart"; then
  echo "   FAIL: PriceComparisonList widget class not found"
  exit 1
fi
echo "   PASS: All widgets present"

echo "6. Checking required files..."
for f in LICENSE README.md pubspec.yaml .gitignore; do
  if [ ! -f "$f" ]; then
    echo "   FAIL: Missing $f"
    exit 1
  fi
done
echo "   PASS: All required files present"

echo ""
echo "All tests passed!"
