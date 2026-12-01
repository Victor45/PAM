import 'package:flutter/material.dart';
import 'package:lab2/data/models/product/rating_breakdown.dart';

const _green = Color(0xFF4F8F7A);

List<Widget> ratingRows(List<RatingBreakdown> breakdown) {
  return breakdown.map((item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child:Row(
        children: [
          SizedBox(
            width: 14,
            child: Text(
              '${item.stars}',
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
                value: item.percentage / 100,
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
              '${item.percentage}%',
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