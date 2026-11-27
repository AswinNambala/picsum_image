import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:picsum_image/controller/pic_controller.dart';

Widget headerAndToggle({
  required Color dark,
  required Color muted,
  required Color primary,
}) {
  final controller = Get.find<PicController>();

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Explore Feeds',
            style: TextStyle(
              color: dark,
              fontSize: 20,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 2),
          Obx(
            () => Text(
              '${controller.pics.length} curated snapshots',
              style: TextStyle(
                color: muted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
      Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: const Color(0xFFE9ECF6),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Obx(
          () => Row(
            children: [
              _buildToggleOption(
                muted: muted,
                primary: primary,
                icon: Icons.view_agenda_rounded,
                isSelected: !controller.isGrid.value,
                onTap: () => controller.setGridView(false),
              ),
              const SizedBox(width: 2),
              _buildToggleOption(
                muted: muted,
                primary: primary,
                icon: Icons.grid_view_rounded,
                isSelected: controller.isGrid.value,
                onTap: () => controller.setGridView(true),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget _buildToggleOption({
  required IconData icon,
  required bool isSelected,
  required VoidCallback onTap,
  required Color primary,
  required Color muted,
}) {
  return GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        borderRadius: BorderRadius.circular(18),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Icon(
        icon,
        size: 17,
        color: isSelected ? primary : muted,
      ),
    ),
  );
}