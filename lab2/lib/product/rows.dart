import 'package:flutter/material.dart';

const _green = Color(0xFF4F8F7A);

List<Widget> ratingRows() {
  const data = [
    [5, 0.80, '80%'],
    [4, 0.12, '12%'],
    [3, 0.05, '5%'],
    [2, 0.03, '3%'],
    [1, 0.0, '0%'],
  ];

  return data.map((d) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child:Row(
        children: [
          SizedBox(
            width: 14,
            child: Text(
              '${d[0]}',
              style: const TextStyle(
                  fontSize: 12,
                  fontFamily: 'GoogleSans',
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF8A8A8A)),
            ),
          ),
          const Icon(Icons.star, size: 14, color: _green),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: d[1] as double,
                minHeight: 4,
                backgroundColor: const Color(0xFFF1F1F1),
                valueColor: const AlwaysStoppedAnimation(_green),
              ),
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 32,
            child: Text(
              d[2] as String,
              textAlign: TextAlign.right,
              style: const TextStyle(
                  fontSize: 12,
                  fontFamily: 'GoogleSans',
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF000000)),
            ),
          ),
        ],
      ),
    );
  }).toList();
}