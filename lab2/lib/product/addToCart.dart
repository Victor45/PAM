import 'package:flutter/material.dart';

class AddToCart extends StatelessWidget {
  final String label;
  final bool enabled;
  final VoidCallback onTap;

  const AddToCart({
    super.key,
    required this.label,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Opacity(
        opacity: enabled ? 1 : 0.5,
        child: Container(
          width: double.infinity,
          height: 80,
          decoration: const BoxDecoration(
            color: Color(0xFF343434),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/icons/Bag.png',
                width: 24,
                height: 24,
                fit: BoxFit.contain,
                color: Colors.white,
              ),
              SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  height: 1.41,
                  fontFamily: 'GoogleSans',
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
