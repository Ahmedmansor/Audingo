import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/resources/app_paddings.dart';

class NavBarItem extends StatelessWidget {
  final String icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NavBarItem(
      {super.key,
      required this.icon,
      required this.label,
      required this.isSelected,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 42,
            width: 42,
            padding: AppPadding.allSmall,
            decoration: isSelected
                ? const BoxDecoration(
                    color: AppColors.black,
                    shape: BoxShape.circle,
                  )
                : null,
            child: Center(
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  isSelected ? AppColors.white : AppColors.darkGray,
                  BlendMode.srcIn,
                ),
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: SvgAsset(icon),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              color: isSelected ? AppColors.black : AppColors.greyForSmallText,
            ),
          ),
        ],
      ),
    );
  }
}
