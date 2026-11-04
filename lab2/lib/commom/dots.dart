import 'package:flutter/material.dart';

class Dots extends StatelessWidget {
  final Color color;
  const Dots({super.key, this.color = Colors.white});

  Widget _dot() => Container(
    width: 4.5,
    height: 4.5,
    decoration: BoxDecoration(
      color: color,
      shape: BoxShape.circle,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 10.5,
          height: 10.5,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1),
          ),
          child: _dot(),
        ),
        const SizedBox(width: 8),
        _dot(),
        const SizedBox(width: 8),
        _dot(),
      ],
    );
  }
}