import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class LoginFailedModal extends StatelessWidget {
  final String? message;
  final VoidCallback onRetry;
  final VoidCallback onForgotPassword;

  const LoginFailedModal({
    super.key,
    this.message,
    required this.onRetry,
    required this.onForgotPassword,
  });

  static Future<void> show(
    BuildContext context, {
    String? message,
    required VoidCallback onRetry,
    required VoidCallback onForgotPassword,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LoginFailedModal(
        message: message,
        onRetry: onRetry,
        onForgotPassword: onForgotPassword,
      ),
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
          // Drag Handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: isDark ? AppColors.textGrey : AppColors.dividerColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Gaps.dp24,

          // Error Icon
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.errorColor.withValues(alpha: 0.15),
            ),
            child: const Icon(
              Icons.lock_reset_rounded,
              color: AppColors.errorColor,
              size: 36,
            ),
          ),
          Gaps.dp16,

          // Title
          Text(
            'Login Failed',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.white : AppColors.black,
            ),
          ),
          Gaps.dp8,

          // Message
          Text(
            message ??
                'Incorrect email or password. Please double check your credentials and try again.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.textGrey : AppColors.darkGrey,
              height: 1.4,
            ),
          ),
          Gaps.dp24,

          // Try Again Button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                onRetry();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                shape: RoundedRectangleBorder(borderRadius: AppRadius.r12),
                elevation: 0,
              ),
              child: const Text(
                'Try Again',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
          ),
          Gaps.dp12,

          // Forgot Password Link
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onForgotPassword();
            },
            child: Text(
              'Forgot Password?',
              style: TextStyle(
                color: isDark ? AppColors.primaryLight : AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
