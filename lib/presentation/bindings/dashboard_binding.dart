import 'package:get/get.dart';
import 'package:stock_dashboard/data/datasources/crypto_remote_datasource.dart';
import 'package:stock_dashboard/data/repositories/crypto_repository.dart';
import 'package:stock_dashboard/presentation/controllers/dashboard_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(CryptoRemoteDataSource.new);
    Get.lazyPut<CryptoRepository>(
      () => CryptoRepository(Get.find<CryptoRemoteDataSource>()),
    );
    Get.lazyPut<DashboardController>(
      () => DashboardController(Get.find<CryptoRepository>()),
    );
  }
}
