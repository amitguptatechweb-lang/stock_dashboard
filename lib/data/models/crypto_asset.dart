class CryptoAsset {
  const CryptoAsset({
    required this.id,
    required this.name,
    required this.symbol,
    required this.price,
    required this.changePercent24h,
    required this.sparklinePrices,
  });

  final String id;
  final String name;
  final String symbol;
  final double price;
  final double changePercent24h;
  final List<double> sparklinePrices;

  bool get isPositive => changePercent24h >= 0;

  CryptoAsset copyWith({
    double? price,
    double? changePercent24h,
    List<double>? sparklinePrices,
  }) {
    return CryptoAsset(
      id: id,
      name: name,
      symbol: symbol,
      price: price ?? this.price,
      changePercent24h: changePercent24h ?? this.changePercent24h,
      sparklinePrices: sparklinePrices ?? this.sparklinePrices,
    );
  }

  factory CryptoAsset.fromJson(Map<String, dynamic> json) {
    final rawSparkline = json['sparkline_in_7d']?['price'];
    final sparkline = rawSparkline is List
        ? rawSparkline.map((e) => (e as num).toDouble()).toList()
        : <double>[];

    return CryptoAsset(
      id: json['id'] as String,
      name: json['name'] as String,
      symbol: (json['symbol'] as String).toUpperCase(),
      price: (json['current_price'] as num?)?.toDouble() ?? 0,
      changePercent24h:
          (json['price_change_percentage_24h'] as num?)?.toDouble() ?? 0,
      sparklinePrices: sparkline,
    );
  }
}
