import 'package:stock_dashboard/data/datasources/crypto_remote_datasource.dart';
import 'package:stock_dashboard/data/models/crypto_asset.dart';

class CryptoRepository {
  CryptoRepository(this._remoteDataSource);

  final CryptoRemoteDataSource _remoteDataSource;

  Future<List<CryptoAsset>> getAssets() => _remoteDataSource.fetchMarkets();
}
