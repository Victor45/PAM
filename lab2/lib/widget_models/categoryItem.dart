import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lab2/resources/app_colors.dart';
import 'package:lab2/resources/app_text_styles.dart';

class CategoryItem extends StatelessWidget {
  final String iconUrl;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  const CategoryItem({
    super.key,
    required this.iconUrl,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: SizedBox(
      height: 60,
      child: Column(
        children: [
          SizedBox(
            width: 42,
            height: 42,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (selected)
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.brownColor, width: 1),
                    ),
                  ),
                Container(
                  width: 36,
                  height: 36,
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: selected
                        ? AppColors.brownColor
                        : const Color(0xFFF3F3F3),
                  ),
                  child: SvgPicture.network(
                    iconUrl,
                    fit: BoxFit.contain,
                    colorFilter: ColorFilter.mode(
                      selected
                        ? Colors.white
                        : AppColors.categoryIconGreyColor,
                      BlendMode.srcIn
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            style: AppTextStyles.categoryStyle.copyWith(
              color: selected
                  ? AppColors.brownColor
                  : AppColors.categoryIconGreyColor,
            ),
          ),
        ],
      ),
    )
    );
  }
}
