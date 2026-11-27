import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:picsum_image/controller/pic_controller.dart';
import 'package:picsum_image/core/app_theme.dart';
import 'package:picsum_image/models/pic_model.dart';

class ImageProfileScreen extends StatelessWidget {
  const ImageProfileScreen({super.key, required this.pic});

  final PicModel pic;

  static const Color _tealBg = Color(0xFF86F2E1);
  static const Color _tealText = Color(0xFF0B6B5E);
  static const Color _statBg = Color(0xFFEDEAFC);

  // Picsum doesn't provide category or camera details, so these are
  // placeholder values picked from the photo id.
  static const List<(String, IconData)> _categories = [
    ('ABSTRACT & TEXTURE', Icons.blur_on_rounded),
    ('LANDSCAPE & NATURE', Icons.landscape_rounded),
    ('CITY & ARCHITECTURE', Icons.location_city_rounded),
    ('MACRO & DETAIL', Icons.filter_vintage_rounded),
  ];
  static const List<String> _shutter = ['1/500s', '1/250s', '1/125s', '1/1000s'];
  static const List<String> _aperture = ['f/4', 'f/2.8', 'f/5.6', 'f/8'];
  static const List<String> _iso = ['ISO 200', 'ISO 100', 'ISO 400', 'ISO 800'];

  int get _idx => (int.tryParse(pic.id) ?? 0) % 4;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PicController>();
    final cardWidth = MediaQuery.of(context).size.width * 0.72;
    final category = _categories[_idx];

    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kBgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_rounded, color: kTextDark),
        ),
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFF6B3EE8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/images/app_logo.png',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.photo_camera_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Photo Detail',
                  style: TextStyle(
                    color: kTextDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
                Text(
                  'Picsum Image',
                  style: TextStyle(
                    color: kTextMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            children: [
              // Photo card
              SizedBox(
                width: cardWidth,
                child: AspectRatio(
                  aspectRatio: 4 / 5,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: kShadowColor.withValues(alpha: 0.14),
                          blurRadius: 22,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(26),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            pic.downloadUrl,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return Container(
                                color: kPlaceholder,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: kPrimaryPurple,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (_, __, ___) => Container(
                              color: kPlaceholder,
                              child: const Icon(
                                Icons.image_outlined,
                                color: kTextMuted,
                                size: 40,
                              ),
                            ),
                          ),
                          // Ratio badge
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.crop_portrait_rounded,
                                    size: 12,
                                    color: kTextDark,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    '4 : 5',
                                    style: TextStyle(
                                      color: kTextDark,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Like button
                          Positioned(
                            bottom: 12,
                            right: 12,
                            child: Obx(() {
                              final isLiked =
                                  controller.likedIds.contains(pic.id);
                              return GestureDetector(
                                onTap: () => controller.toggleLike(pic.id),
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    isLiked
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    size: 18,
                                    color: isLiked
                                        ? kPrimaryPurple
                                        : kTextDark,
                                  ),
                                ),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Category chip
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _tealBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(category.$2, size: 13, color: _tealText),
                    const SizedBox(width: 6),
                    Text(
                      category.$1,
                      style: const TextStyle(
                        color: _tealText,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Asset identifier
              const Text(
                'ASSET IDENTIFIER',
                style: TextStyle(
                  color: kTextMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'ID: #${pic.id}',
                    style: const TextStyle(
                      color: kTextDark,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.verified_outlined,
                    size: 18,
                    color: kPrimaryPurple,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Author
              const Text(
                'AUTHOR',
                style: TextStyle(
                  color: kTextMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                pic.author,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: kTextDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.image_outlined,
                    size: 14,
                    color: kTextMuted,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '${pic.imageWidth} × ${pic.imageHeight} px',
                    style: const TextStyle(
                      color: kTextMuted,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(
                    '  ·  ',
                    style: TextStyle(color: kTextMuted, fontSize: 11.5),
                  ),
                  const Text(
                    'JPG FORMAT',
                    style: TextStyle(
                      color: kTextDark,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Camera stats
              Row(
                children: [
                  Expanded(
                    child: _statCard(Icons.shutter_speed_rounded, _shutter[_idx]),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _statCard(Icons.camera_rounded, _aperture[_idx]),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _statCard(Icons.iso_rounded, _iso[_idx]),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: _statBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, size: 16, color: kPrimaryPurple),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: kTextDark,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}