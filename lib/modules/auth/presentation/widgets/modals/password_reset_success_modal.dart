import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class PasswordResetSuccessModal extends StatelessWidget {
  final VoidCallback onGoToLogin;

  const PasswordResetSuccessModal({
    super.key,
    required this.onGoToLogin,
  });

  static Future<void> show(
    BuildContext context, {
    required VoidCallback onGoToLogin,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (context) =>
          PasswordResetSuccessModal(onGoToLogin: onGoToLogin),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkThemeSurface : AppColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.successColor.withValues(alpha: 0.15),
            ),
            child: const Icon(
              Icons.check_rounded,
              color: AppColors.successColor,
              size: 40,
            ),
          ),
          Gaps.dp16,
          Text(
            'Password Reset Complete',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          Gaps.dp8,
          Text(
            'Your password has been successfully updated. You can now log in with your new password.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.textGrey : AppColors.darkGrey,
              height: 1.4,
            ),
          ),
          Gaps.dp24,
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                onGoToLogin();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(borderRadius: AppRadius.r12),
                elevation: 0,
              ),
              child: const Text(
                'Back to Login',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
