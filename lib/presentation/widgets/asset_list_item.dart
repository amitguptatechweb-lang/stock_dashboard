import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stock_dashboard/core/theme/app_colors.dart';
import 'package:stock_dashboard/data/models/crypto_asset.dart';

class AssetListItem extends StatelessWidget {
  const AssetListItem({super.key, required this.asset});

  final CryptoAsset asset;

  static final _priceFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
  static final _percentFormat = NumberFormat('+#0.00;-#0.00');

  @override
  Widget build(BuildContext context) {
    final changeColor = asset.isPositive ? AppColors.gain : AppColors.loss;

    return RepaintBoundary(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            _SymbolAvatar(symbol: asset.symbol),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    asset.name,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    asset.symbol,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatPrice(asset.price),
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: changeColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${_percentFormat.format(asset.changePercent24h)}%',
                    style: TextStyle(
                      color: changeColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    if (price >= 1) return _priceFormat.format(price);
    return '\$${price.toStringAsFixed(4)}';
  }
}

class _SymbolAvatar extends StatelessWidget {
  const _SymbolAvatar({required this.symbol});

  final String symbol;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 20,
      backgroundColor: AppColors.surface,
      child: Text(
        symbol.length >= 2 ? symbol.substring(0, 2) : symbol,
        style: const TextStyle(
          color: AppColors.accent,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}
