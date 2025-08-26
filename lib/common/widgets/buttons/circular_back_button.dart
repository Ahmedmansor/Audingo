import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/buttons/circular_icon_button.dart';
import 'package:audingo/resources/dimensions.dart';
import 'package:audingo/resources/image_paths.dart';

class CircularBackButton extends StatelessWidget {
  const CircularBackButton({
    super.key,
    this.size = Dimensions.dp40,
    this.color = AppColors.gentleGrayLavender,
    this.onPressed,
  });

  final double size;
  final Color? color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return CircularIconButton(
      onPressed: onPressed ?? () => context.pop(),
      icon: ImagePaths.icBack ,
      size: size,
      backgroundColor: color ?? AppColors.gentleGrayLavender,
    );
  }
}
