import 'package:flutter/material.dart';
import 'package:picsum_image/core/app_theme.dart';
import 'package:picsum_image/models/pic_model.dart';

class ImageProfileScreen extends StatelessWidget {
  const ImageProfileScreen({super.key, required this.pic});

  final PicModel pic;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kBgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: kTextDark),
        title: const Text(
          'Image Details',
          style: TextStyle(
            color: kTextDark,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: kShadowColor.withValues(alpha: 0.08),
                      blurRadius: 18,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(
                    pic.downloadUrl,
                    width: width * 0.8,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        width: width * 0.8,
                        height: width * 0.6,
                        color: kPlaceholder,
                        child: const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: kPrimaryPurple,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (_, _, _) => Container(
                      width: width * 0.8,
                      height: width * 0.6,
                      color: kPlaceholder,
                      child: const Icon(
                        Icons.image_outlined,
                        color: kTextMuted,
                        size: 40,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'ID',
                style: TextStyle(
                  color: kTextMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '#${pic.id}',
                style: const TextStyle(
                  color: kPrimaryPurple,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'AUTHOR',
                style: TextStyle(
                  color: kTextMuted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                pic.author,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: kTextDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}