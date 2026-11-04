import 'package:flutter/material.dart';
import 'package:lab2/resources/app_colors.dart';

class GridSection extends StatelessWidget {
  const GridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 160,
          child: Container(
            height: 194,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.bottomSectionsColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Image.asset(
                    'assets/images/office_life.png',
                    height: 194,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('T-Shirts',
                            style: TextStyle(
                                fontSize: 13,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.26,
                                color: AppColors.bottomSectionsTextColor
                            )
                        ),
                        const SizedBox(height: 12),
                        const Text('The Office Life',
                            style: TextStyle(
                                fontSize: 17,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w300)
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 194,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.bottomSectionsColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            'Dresses', 
                            style: TextStyle(
                                fontSize: 13, 
                                fontFamily: 'Roboto', 
                                fontWeight: FontWeight.w400,
                                letterSpacing: 0.26,
                                color: AppColors.bottomSectionsTextColor
                            )
                        ),
                        const SizedBox(height: 20),
                        const Text('Elegant Design',
                            style: TextStyle(
                                fontSize: 18,
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w300)
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Image.asset(
                    'assets/images/elegant_design.png',
                    height: 194,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}