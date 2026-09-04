import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class SocialAuthButtons extends StatelessWidget {
  final VoidCallback onGooglePressed;
  final VoidCallback onApplePressed;
  final bool isLoading;

  const SocialAuthButtons({
    super.key,
    required this.onGooglePressed,
    required this.onApplePressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Divider(
                color: isDark
                    ? AppColors.darkThemeBorder
                    : AppColors.dividerColor,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'OR CONTINUE WITH',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                  color: isDark ? AppColors.textGrey : AppColors.darkGrey,
                ),
              ),
            ),
            Expanded(
              child: Divider(
                color: isDark
                    ? AppColors.darkThemeBorder
                    : AppColors.dividerColor,
              ),
            ),
          ],
        ),
        Gaps.dp20,
        Row(
          children: [
            Expanded(
              child: _SocialButton(
                icon: Icons.g_mobiledata_rounded,
                label: 'Google',
                onPressed: isLoading ? null : onGooglePressed,
                isDark: isDark,
              ),
            ),
            Gaps.dp16,
            Expanded(
              child: _SocialButton(
                icon: Icons.apple_rounded,
                label: 'Apple',
                onPressed: isLoading ? null : onApplePressed,
                isDark: isDark,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool isDark;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: AppRadius.r12,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          borderRadius: AppRadius.r12,
          color: isDark
              ? AppColors.darkThemeSecondary
              : AppColors.offWhiteLightGrey.withValues(alpha: 0.5),
          border: Border.all(
            color: isDark
                ? AppColors.darkThemeBorder
                : AppColors.dividerColor,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 26,
              color: isDark ? AppColors.white : AppColors.black,
            ),
            Gaps.dp8,
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: isDark ? AppColors.white : AppColors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
