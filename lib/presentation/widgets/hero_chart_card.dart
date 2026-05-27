import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stock_dashboard/core/theme/app_colors.dart';
import 'package:stock_dashboard/data/models/crypto_asset.dart';

class HeroChartCard extends StatelessWidget {
  const HeroChartCard({super.key, required this.asset});

  final CryptoAsset asset;

  static final _priceFormat = NumberFormat.currency(symbol: '\$', decimalDigits: 2);
  static final _percentFormat = NumberFormat('+#0.00;-#0.00');

  @override
  Widget build(BuildContext context) {
    final changeColor = asset.isPositive ? AppColors.gain : AppColors.loss;
    final spots = _buildSpots(asset.sparklinePrices);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.card,
            AppColors.card.withValues(alpha: 0.8),
            changeColor.withValues(alpha: 0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.gain.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'TOP PERFORMER',
                  style: TextStyle(
                    color: AppColors.gain,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                asset.isPositive ? Icons.trending_up : Icons.trending_down,
                color: changeColor,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            asset.name,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            asset.symbol,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _formatPrice(asset.price),
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '${_percentFormat.format(asset.changePercent24h)}% (24h)',
                style: TextStyle(
                  color: changeColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            child: spots.length < 2
                ? const Center(
                    child: Text(
                      'Chart data loading...',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  )
                : LineChart(
                    LineChartData(
                      gridData: const FlGridData(show: false),
                      titlesData: const FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      minX: 0,
                      maxX: spots.last.x,
                      minY: _minY(spots),
                      maxY: _maxY(spots),
                      lineTouchData: const LineTouchData(enabled: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: spots,
                          isCurved: true,
                          color: changeColor,
                          barWidth: 2.5,
                          isStrokeCapRound: true,
                          dotData: const FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              colors: [
                                changeColor.withValues(alpha: 0.35),
                                changeColor.withValues(alpha: 0.02),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ],
                    ),
                    duration: const Duration(milliseconds: 300),
                  ),
          ),
        ],
      ),
    );
  }

  List<FlSpot> _buildSpots(List<double> prices) {
    if (prices.isEmpty) return [];
    final step = prices.length > 48 ? prices.length / 48 : 1.0;
    final sampled = <double>[];
    for (var i = 0; i < prices.length; i += step.ceil()) {
      sampled.add(prices[i]);
    }
    if (sampled.isEmpty) sampled.addAll(prices);

    return List.generate(
      sampled.length,
      (index) => FlSpot(index.toDouble(), sampled[index]),
    );
  }

  double _minY(List<FlSpot> spots) {
    final min = spots.map((s) => s.y).reduce((a, b) => a < b ? a : b);
    return min * 0.995;
  }

  double _maxY(List<FlSpot> spots) {
    final max = spots.map((s) => s.y).reduce((a, b) => a > b ? a : b);
    return max * 1.005;
  }

  String _formatPrice(double price) {
    if (price >= 1) return _priceFormat.format(price);
    return '\$${price.toStringAsFixed(4)}';
  }
}
