import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/cubits/layout_state.dart';
import 'package:audingo/modules/bottom_nav_bar/presentation/widgets/nav_bar_item.dart';
import 'package:audingo/resources/image_paths.dart';

class CustomBottomNavBar extends StatelessWidget {
  final LayoutState layoutState;
  final VoidCallback onHomePressed;
  final VoidCallback onProfilePressed;

  const CustomBottomNavBar({
    super.key,
    required this.layoutState,
    required this.onHomePressed,
    required this.onProfilePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 32,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(64),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 25, sigmaY: 15),
            child: Container(
              height: 82,
              decoration: BoxDecoration(
                color: AppColors.navBarBackgroundGray.withAlpha(20),
                borderRadius: BorderRadius.circular(64),
              ),
              child: Material(
                color: Colors.transparent,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    NavBarItem(
                      icon: ImagePaths.icHomeNavBar,
                      label: Localization.keys.home,
                      isSelected: layoutState.selectedIndex == 0,
                      onTap: onHomePressed,
                    ),
                    NavBarItem(
                      icon: ImagePaths.icProfileNavBar,
                      label: Localization.keys.profile,
                      isSelected: layoutState.selectedIndex == 1,
                      onTap: onProfilePressed,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
