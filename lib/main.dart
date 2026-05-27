import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stock_dashboard/core/theme/app_theme.dart';
import 'package:stock_dashboard/presentation/bindings/dashboard_binding.dart';
import 'package:stock_dashboard/presentation/pages/dashboard_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StockDashboardApp());
}

class StockDashboardApp extends StatelessWidget {
  const StockDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Stock Dashboard',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialBinding: DashboardBinding(),
      home: const DashboardPage(),
    );
  }
}
