import 'package:flutter/material.dart';
import 'package:stock_dashboard/core/theme/app_colors.dart';

class AssetSearchBar extends StatelessWidget {
  const AssetSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(color: AppColors.textPrimary),
      decoration: const InputDecoration(
        hintText: 'Search by name or ticker...',
        prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
        suffixIcon: Icon(Icons.filter_list, color: AppColors.textSecondary),
      ),
    );
  }
}
