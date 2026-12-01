import 'package:flutter/material.dart';

class Dots extends StatelessWidget {
  final int count;
  final int activeIndex;
  final Color color;

  const Dots({
    super.key,
    required this.count,
    this.activeIndex = 0,
    this.color = Colors.white});

  Widget _dot() => Container(
    width: 4.5,
    height: 4.5,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
    ),
  );

  Widget _activeDot() => Container(
    width: 10.5,
    height: 10.5,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: color, width: 1),
    ),
    child: _dot(),
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < count; i++)...[
          if (i > 0) const SizedBox(width: 8),
          i == activeIndex ? _activeDot() : _dot(),
        ]
      ],
    );
  }
}