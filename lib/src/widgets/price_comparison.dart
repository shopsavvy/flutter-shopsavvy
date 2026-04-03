import 'package:flutter/material.dart';
import '../models.dart';

/// A widget that displays a list of retailer offers for price comparison.
///
/// Shows retailer name, price, availability, and condition for each offer.
/// Offers are displayed sorted by price (lowest first).
///
/// ```dart
/// PriceComparisonList(
///   offers: productWithOffers.offers,
///   onOfferTap: (offer) => launchUrl(Uri.parse(offer.url!)),
/// )
/// ```
class PriceComparisonList extends StatelessWidget {
  /// The list of offers to display.
  final List<Offer> offers;

  /// Called when an offer row is tapped.
  final void Function(Offer offer)? onOfferTap;

  /// Currency code for price display (default: USD).
  final String currency;

  const PriceComparisonList({
    super.key,
    required this.offers,
    this.onOfferTap,
    this.currency = 'USD',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sorted = List<Offer>.from(offers)
      ..sort((a, b) => (a.price ?? double.infinity).compareTo(b.price ?? double.infinity));

    if (sorted.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text(
            'No offers available',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sorted.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final offer = sorted[index];
        final isLowest = index == 0;

        return ListTile(
          onTap: onOfferTap != null ? () => onOfferTap!(offer) : null,
          leading: CircleAvatar(
            backgroundColor: isLowest
                ? theme.colorScheme.primaryContainer
                : theme.colorScheme.surfaceContainerHighest,
            child: Text(
              (offer.retailer ?? '?')[0].toUpperCase(),
              style: TextStyle(
                color: isLowest
                    ? theme.colorScheme.onPrimaryContainer
                    : theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(
            offer.retailer ?? 'Unknown Retailer',
            style: theme.textTheme.bodyLarge,
          ),
          subtitle: Row(
            children: [
              if (offer.availability != null) ...[
                Icon(
                  offer.availability!.toLowerCase().contains('in stock')
                      ? Icons.check_circle
                      : Icons.info,
                  size: 14,
                  color: offer.availability!.toLowerCase().contains('in stock')
                      ? Colors.green
                      : theme.colorScheme.outline,
                ),
                const SizedBox(width: 4),
                Text(
                  offer.availability!,
                  style: theme.textTheme.bodySmall,
                ),
              ],
              if (offer.condition != null && offer.condition != 'New') ...[
                const SizedBox(width: 8),
                Text(
                  offer.condition!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.tertiary,
                  ),
                ),
              ],
            ],
          ),
          trailing: offer.price != null
              ? Text(
                  _formatPrice(offer.price!, offer.currency ?? currency),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isLowest ? theme.colorScheme.primary : null,
                  ),
                )
              : Text(
                  'N/A',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
        );
      },
    );
  }

  static String _formatPrice(double price, String currency) {
    switch (currency.toUpperCase()) {
      case 'USD':
        return '\$${price.toStringAsFixed(2)}';
      case 'EUR':
        return '${price.toStringAsFixed(2)} \u20AC';
      case 'GBP':
        return '\u00A3${price.toStringAsFixed(2)}';
      default:
        return '${price.toStringAsFixed(2)} $currency';
    }
  }
}
