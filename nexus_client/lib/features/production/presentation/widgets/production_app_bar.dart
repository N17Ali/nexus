import 'package:flutter/material.dart';
import 'package:nexus/core/common/widgets/expandable_search_bar.dart';
import 'package:nexus/features/production/presentation/controllers/production_page_controller.dart';
import 'package:nexus/features/production/presentation/widgets/production_add_button.dart';

class ProductionAppBar extends StatelessWidget implements PreferredSizeWidget {
  final ProductionPageController controller;
  final bool canManage;

  const ProductionAppBar({
    super.key,
    required this.controller,
    required this.canManage,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: SafeArea(
        child: Stack(
          children: [_buildBaseAppBar(context), _buildSearchOverlay(context)],
        ),
      ),
    );
  }

  Widget _buildBaseAppBar(BuildContext context) {
    return Container(
      height: kToolbarHeight,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'مدیریت تولید',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ),
          if (canManage) ProductionAddButton(controller: controller),
        ],
      ),
    );
  }

  Widget _buildSearchOverlay(BuildContext context) {
    return Positioned(
      top: 4,
      bottom: 4,
      right: 16,
      left: canManage ? 72 : 16,
      child: ExpandableSearchBar(
        focusNode: controller.searchFocusNode,
        controller: controller.filterController,
        hintText: 'جستجو...',
        onClose: () => controller.onSearchClose(context),
      ),
    );
  }
}
