import 'dart:math';

import 'package:stock_dashboard/data/models/crypto_asset.dart';

/// Fallback when CoinGecko is rate-limited or offline.
class MockCryptoDataSource {
  static final _random = Random();

  static List<CryptoAsset> initialAssets() {
    const seeds = [
      ('bitcoin', 'Bitcoin', 'BTC', 67250.0, 2.4),
      ('ethereum', 'Ethereum', 'ETH', 3450.0, 1.8),
      ('solana', 'Solana', 'SOL', 178.5, 5.2),
      ('cardano', 'Cardano', 'ADA', 0.62, -0.9),
      ('ripple', 'XRP', 'XRP', 0.58, 3.1),
      ('polkadot', 'Polkadot', 'DOT', 7.2, -1.2),
      ('dogecoin', 'Dogecoin', 'DOGE', 0.14, 4.5),
      ('avalanche', 'Avalanche', 'AVAX', 38.4, 2.0),
      ('chainlink', 'Chainlink', 'LINK', 15.8, -0.5),
      ('polygon', 'Polygon', 'MATIC', 0.72, 1.1),
    ];

    return seeds
        .map(
          (s) => CryptoAsset(
            id: s.$1,
            name: s.$2,
            symbol: s.$3,
            price: s.$4,
            changePercent24h: s.$5,
            sparklinePrices: _generateSparkline(s.$4),
          ),
        )
        .toList();
  }

  static List<double> _generateSparkline(double basePrice) {
    var price = basePrice * 0.97;
    return List.generate(48, (_) {
      price += price * (_random.nextDouble() * 0.02 - 0.01);
      return price;
    });
  }

  static CryptoAsset tickPrice(CryptoAsset asset) {
    final delta = asset.price * (_random.nextDouble() * 0.006 - 0.003);
    final newPrice = (asset.price + delta).clamp(0.0001, double.infinity);
    final changeDelta = _random.nextDouble() * 0.15 - 0.075;

    final updatedSparkline = List<double>.from(asset.sparklinePrices);
    if (updatedSparkline.isNotEmpty) {
      updatedSparkline.removeAt(0);
      updatedSparkline.add(newPrice);
    } else {
      updatedSparkline.add(newPrice);
    }

    return asset.copyWith(
      price: newPrice,
      changePercent24h: asset.changePercent24h + changeDelta,
      sparklinePrices: updatedSparkline,
    );
  }
}
