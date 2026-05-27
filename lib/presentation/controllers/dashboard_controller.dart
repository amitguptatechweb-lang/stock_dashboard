import 'dart:async';

import 'package:get/get.dart';
import 'package:stock_dashboard/data/datasources/mock_crypto_datasource.dart';
import 'package:stock_dashboard/data/models/crypto_asset.dart';
import 'package:stock_dashboard/data/repositories/crypto_repository.dart';

class DashboardController extends GetxController {
  DashboardController(this._repository);

  final CryptoRepository _repository;

  final List<CryptoAsset> _assets = [];
  final RxString searchQuery = ''.obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxBool usingMockData = false.obs;

  Timer? _priceTimer;

  List<CryptoAsset> get assets => _assets;

  List<CryptoAsset> get filteredAssets {
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isEmpty) return List.unmodifiable(_assets);

    return _assets
        .where(
          (asset) =>
              asset.name.toLowerCase().contains(query) ||
              asset.symbol.toLowerCase().contains(query),
        )
        .toList();
  }

  CryptoAsset? get topPerformer {
    if (_assets.isEmpty) return null;
    return _assets.reduce(
      (a, b) => a.changePercent24h >= b.changePercent24h ? a : b,
    );
  }

  CryptoAsset? assetById(String id) {
    try {
      return _assets.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadAssets();
  }

  @override
  void onClose() {
    _priceTimer?.cancel();
    super.onClose();
  }

  Future<void> loadAssets() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _repository.getAssets();
      _assets
        ..clear()
        ..addAll(result);
      usingMockData.value = false;
      _startLiveUpdates();
    } catch (_) {
      _assets
        ..clear()
        ..addAll(MockCryptoDataSource.initialAssets());
      usingMockData.value = true;
      errorMessage.value =
          'Using offline mock data (API unavailable or rate limited).';
      _startLiveUpdates();
    } finally {
      isLoading.value = false;
      update(['hero']);
    }
  }

  void setSearchQuery(String value) {
    searchQuery.value = value;
    update(['search']);
  }

  void _startLiveUpdates() {
    _priceTimer?.cancel();
    _priceTimer = Timer.periodic(const Duration(seconds: 5), (_) {
      _tickPrices();
    });
  }

  void _tickPrices() {
    if (_assets.isEmpty) return;

    for (var i = 0; i < _assets.length; i++) {
      final updated = usingMockData.value
          ? MockCryptoDataSource.tickPrice(_assets[i])
          : _simulateLiveTick(_assets[i]);
      _assets[i] = updated;
      update(['row_${updated.id}']);
    }

    update(['hero']);
  }

  CryptoAsset _simulateLiveTick(CryptoAsset asset) {
    final volatility = asset.price * 0.0025;
    final direction = (asset.changePercent24h >= 0 ? 1 : -1) * 0.6;
    final delta = volatility * direction * (0.5 + (asset.id.hashCode % 100) / 100);
    final newPrice = (asset.price + delta).clamp(0.0001, double.infinity);

    final sparkline = List<double>.from(asset.sparklinePrices);
    if (sparkline.isNotEmpty) {
      sparkline.removeAt(0);
      sparkline.add(newPrice);
    }

    return asset.copyWith(
      price: newPrice,
      sparklinePrices: sparkline,
    );
  }

  Future<void> refresh() => loadAssets();
}
