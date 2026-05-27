import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:stock_dashboard/core/theme/app_colors.dart';
import 'package:stock_dashboard/presentation/controllers/dashboard_controller.dart';
import 'package:stock_dashboard/presentation/widgets/asset_list_item.dart';
import 'package:stock_dashboard/presentation/widgets/asset_search_bar.dart';
import 'package:stock_dashboard/presentation/widgets/hero_chart_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final _searchController = TextEditingController();
  late final DashboardController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.find<DashboardController>();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Market Dashboard'),
        actions: [
          Obx(
            () => _controller.usingMockData.value
                ? const Padding(
                    padding: EdgeInsets.only(right: 8),
                    child: Chip(
                      label: Text('MOCK', style: TextStyle(fontSize: 10)),
                      backgroundColor: AppColors.surface,
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          IconButton(
            onPressed: _controller.refresh,
            icon: const Icon(Icons.refresh, color: AppColors.textSecondary),
          ),
        ],
      ),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.accent),
          );
        }

        return RefreshIndicator(
          onRefresh: _controller.refresh,
          color: AppColors.accent,
          backgroundColor: AppColors.surface,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: AssetSearchBar(
                    controller: _searchController,
                    onChanged: _controller.setSearchQuery,
                  ),
                ),
              ),
              if (_controller.errorMessage.value.isNotEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      _controller.errorMessage.value,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              SliverToBoxAdapter(
                child: GetBuilder<DashboardController>(
                  id: 'hero',
                  builder: (ctrl) {
                    final top = ctrl.topPerformer;
                    if (top == null) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: HeroChartCard(asset: top),
                    );
                  },
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: GetBuilder<DashboardController>(
                  id: 'search',
                  builder: (ctrl) {
                    final items = ctrl.filteredAssets;
                    if (items.isEmpty) {
                      return const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Text(
                            'No assets match your search',
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ),
                      );
                    }

                    return SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final asset = items[index];
                          return GetBuilder<DashboardController>(
                            id: 'row_${asset.id}',
                            builder: (c) {
                              final current = c.assetById(asset.id) ?? asset;
                              return AssetListItem(asset: current);
                            },
                          );
                        },
                        childCount: items.length,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
