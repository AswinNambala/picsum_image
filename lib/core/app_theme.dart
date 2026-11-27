import 'package:flutter/material.dart';
import 'package:picsum_image/models/pic_model.dart';

const Color kPrimaryPurple = Color(0xFF4F2EE8);
const Color kBgColor = Color(0xFFF5F6FB);
const Color kCardColor = Colors.white;
const Color kTextDark = Color(0xFF171821);
const Color kTextMuted = Color(0xFF7B7F95);
const Color kPlaceholder = Color(0xFFE7EAF4);
const Color kShadowColor = Color(0xFF1A1F3C);

const _avatarBg = [
  Color(0xFFEDE9FE),
  Color(0xFFDCFCE7),
  Color(0xFFFFE4E6),
  Color(0xFFE0F2FE),
  Color(0xFFFEF3C7),
];

const _avatarText = [
  Color(0xFF4F2EE8),
  Color(0xFF15803D),
  Color(0xFFBE123C),
  Color(0xFF0369A1),
  Color(0xFFB45309),
];

int _idx(String id) =>
    (int.tryParse(id) ?? id.hashCode).abs() % _avatarBg.length;

Color getAvatarBgColor(String id) => _avatarBg[_idx(id)];
Color getAvatarTextColor(String id) => _avatarText[_idx(id)];

String getInitials(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty);
  if (parts.isEmpty) return '?';
  return parts.take(2).map((e) => e[0].toUpperCase()).join();
}

String formatResolutionBadge(PicModel pic) {
  if (pic.imageWidth >= 3840) return '4K';
  if (pic.imageWidth >= 1920) return 'FHD';
  if (pic.imageWidth >= 1280) return 'HD';
  return '${pic.imageWidth}x${pic.imageHeight}';
}