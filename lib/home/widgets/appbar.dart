import 'package:flutter/material.dart';

Widget picAppbar({required Color dark, required Color muted}) {
  return Row(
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
            'assets/picsum logo.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
      const SizedBox(width: 10),
       Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Picsum Image',
            style: TextStyle(
              color: dark,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              height: 1.15,
            ),
          ),
          Text(
            'Explore Feed',
            style: TextStyle(
              color: muted,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ],
  );
}
