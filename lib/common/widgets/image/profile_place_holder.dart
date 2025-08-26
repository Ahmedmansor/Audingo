import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';

class ProfilePlaceHolder extends StatelessWidget {
  final Widget child;
  final double? size;

  const ProfilePlaceHolder({super.key, required this.child, this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size ?? 46,
      height: size ?? 46,
      decoration: BoxDecoration(
        color: AppColors.richBlack,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 1,
        ),
      ),
      child: ClipOval(child: child),
    );
  }
}
