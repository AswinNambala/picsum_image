import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:picsum_image/controller/pic_controller.dart';
import 'package:picsum_image/core/app_theme.dart';
import 'package:picsum_image/home/widgets/appbar.dart';
import 'package:picsum_image/home/widgets/head_section.dart';
import 'package:picsum_image/home/widgets/info_banner.dart';
import 'package:picsum_image/home/widgets/pics_gird_tile.dart';
import 'package:picsum_image/home/widgets/pics_list_tile.dart';
import 'package:picsum_image/profile/image_profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final controller = Get.put(PicController());

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kBgColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 16,
        title: picAppbar(dark: kTextDark, muted: kTextMuted),
        actions: [
          Container(
            width: 34,
            height: 34,
            margin: const EdgeInsets.only(right: 16),
            decoration: const BoxDecoration(
              color: kPrimaryPurple,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: 18,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              headerAndToggle(
                dark: kTextDark,
                muted: kTextMuted,
                primary: kPrimaryPurple,
              ),
              const SizedBox(height: 14),
              _buildSearchBar(),
              const SizedBox(height: 14),
              infoBanner(primary: kPrimaryPurple),
              const SizedBox(height: 16),
              Obx(_buildContent),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (controller.isLoading.value) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 60),
        child: Center(child: CircularProgressIndicator(color: kPrimaryPurple)),
      );
    }

    if (controller.errorMessage.value.isNotEmpty) {
      return _buildErrorState();
    }

    final items = controller.filteredPics;
    if (items.isEmpty) return _buildEmptyState();

    void openProfile(int index) =>
        Get.to(() => ImageProfileScreen(pic: items[index]));

    return controller.isGrid.value
        ? GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (_, index) =>
                PicGridTile(pic: items[index], onTap: () => openProfile(index)),
          )
        : ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (_, index) =>
                PicListTile(pic: items[index], onTap: () => openProfile(index)),
          );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE6E8F2)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E2238).withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: kTextMuted, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                controller.onSearch(value);
                setState(() {}); // refresh the clear button
              },
              style: const TextStyle(
                color: kTextDark,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
              decoration: const InputDecoration(
                hintText: 'Search photographer or #id...',
                hintStyle: TextStyle(color: kTextMuted, fontSize: 13),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                controller.onSearch('');
                setState(() {});
              },
              child: Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8EBF7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close_rounded,
                  size: 14,
                  color: kPrimaryPurple,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: const Column(
        children: [
          Icon(Icons.search_off_rounded, size: 40, color: kTextMuted),
          SizedBox(height: 8),
          Text(
            'No matching photographs found',
            style: TextStyle(
              color: kTextMuted,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          const Icon(Icons.wifi_off_rounded, size: 40, color: kTextMuted),
          const SizedBox(height: 8),
          Text(
            controller.errorMessage.value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: kTextMuted,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: controller.fetchPics,
            icon: const Icon(Icons.refresh_rounded, color: kPrimaryPurple),
            label: const Text('Retry', style: TextStyle(color: kPrimaryPurple)),
          ),
        ],
      ),
    );
  }
}
