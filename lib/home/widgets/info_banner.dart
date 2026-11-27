  import 'package:flutter/material.dart';

Widget infoBanner({required Color primary}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFECEEF9),
        borderRadius: BorderRadius.circular(14),
      ),
      child:  Row(
        children: [
          Icon(Icons.touch_app_outlined, color: primary, size: 18),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Tap any photograph to examine full resolution and EXIF data',
              style: TextStyle(
                color: Color(0xFF535875),
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }