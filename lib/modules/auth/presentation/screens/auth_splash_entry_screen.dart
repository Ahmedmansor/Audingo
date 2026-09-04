import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_bloc.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_event.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_state.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthSplashEntryScreen extends StatelessWidget {
  const AuthSplashEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.maybeWhen(
          guest: () {
            const LayoutRoute().go(context);
          },
          authenticated: (user, isNewUser, isOnboardingCompleted) {
            if (isNewUser || !isOnboardingCompleted) {
              const OnboardingFlowRoute().go(context);
            } else {
              const LayoutRoute().go(context);
            }
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        backgroundColor:
            isDark ? AppColors.darkThemeBg : AppColors.lightThemeBg,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Glowing Logo & Branding
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark
                              ? AppColors.darkThemeSecondary
                              : AppColors.offWhiteLightGrey,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.25),
                              blurRadius: 36,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Container(
                              width: 110,
                              height: 110,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.primary
                                      .withValues(alpha: 0.3),
                                  width: 2,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.local_library_rounded,
                              size: 56,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                      Gaps.dp24,
                      Text(
                        'Audingo',
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: isDark ? AppColors.white : AppColors.black,
                          letterSpacing: -0.5,
                        ),
                      ),
                      Gaps.dp8,
                      Text(
                        'Your premier audio experience.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color:
                              isDark ? AppColors.textGrey : AppColors.darkGrey,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 3),

                // Action Buttons
                Column(
                  children: [
                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          const LoginRoute().go(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          elevation: 4,
                          shadowColor:
                              AppColors.primary.withValues(alpha: 0.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.r12,
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.login_rounded, size: 20),
                            Gaps.dp8,
                            Text(
                              'Login',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Gaps.dp16,

                    // Continue as Guest Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton(
                        onPressed: () {
                          context
                              .read<AuthBloc>()
                              .add(const AuthEvent.continueAsGuestRequested());
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor:
                              isDark ? AppColors.white : AppColors.black,
                          side: BorderSide(
                            color: isDark
                                ? AppColors.darkThemeBorder
                                : AppColors.dividerColor,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.r12,
                          ),
                        ),
                        child: const Text(
                          'Continue as Guest',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    Gaps.dp24,

                    // Sign Up Prompt
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: TextStyle(
                            color: isDark
                                ? AppColors.textGrey
                                : AppColors.darkGrey,
                            fontSize: 14,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            const SignUpRoute().go(context);
                          },
                          child: const Text(
                            'Sign Up',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Gaps.dp12,
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
