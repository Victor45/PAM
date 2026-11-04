import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 26,
      child: Padding(
        padding: const EdgeInsetsGeometry.symmetric(horizontal: 32),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {},
              child: Image.asset(
                'assets/icons/menu.png',
                width: 18,
                height: 17,
              ),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'GemStore',
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: 'GoogleSans',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Image.asset(
              'assets/icons/Bell_pin.png',
              width: 26,
              height: 26,
            )
          ],
        ),
      ),
    );
  }
}
