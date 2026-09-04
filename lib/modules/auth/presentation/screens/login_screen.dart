import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/data/utils/email_validator_helper.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_bloc.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_event.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_state.dart';
import 'package:audingo/modules/auth/presentation/widgets/auth_header_widget.dart';
import 'package:audingo/modules/auth/presentation/widgets/custom_auth_text_field.dart';
import 'package:audingo/modules/auth/presentation/widgets/modals/login_failed_modal.dart';
import 'package:audingo/modules/auth/presentation/widgets/social_auth_buttons.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitLogin() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            AuthEvent.signInRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        state.maybeWhen(
          authenticated: (user, isNewUser, isOnboardingCompleted) {
            if (isNewUser || !isOnboardingCompleted) {
              const OnboardingFlowRoute().go(context);
            } else {
              const LayoutRoute().go(context);
            }
          },
          error: (message, _) {
            LoginFailedModal.show(
              context,
              message: message,
              onRetry: _submitLogin,
              onForgotPassword: () {
                const ForgotPasswordRoute().go(context);
              },
            );
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loading: (_) => true,
          orElse: () => false,
        );

        return Scaffold(
          backgroundColor:
              isDark ? AppColors.darkThemeBg : AppColors.lightThemeBg,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: isDark ? AppColors.white : AppColors.black,
                size: 20,
              ),
              onPressed: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  const AuthSplashEntryRoute().go(context);
                }
              },
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AuthHeaderWidget(
                      title: 'Welcome Back',
                      subtitle: 'Sign in to continue your English learning journey.',
                      showLogo: false,
                    ),
                    Gaps.dp32,

                    // Email Field
                    CustomAuthTextField(
                      controller: _emailController,
                      label: 'Email',
                      hint: 'name@example.com',
                      prefixIcon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      enabled: !isLoading,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!EmailValidatorHelper.isValidFormat(value)) {
                          return 'Please enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    Gaps.dp20,

                    // Password Field
                    CustomAuthTextField(
                      controller: _passwordController,
                      label: 'Password',
                      hint: 'Enter your password',
                      prefixIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      enabled: !isLoading,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                    ),
                    Gaps.dp12,

                    // Forgot Password Link
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                const ForgotPasswordRoute().go(context);
                              },
                        child: Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: isDark
                                ? AppColors.primaryLight
                                : AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                    Gaps.dp20,

                    // Sign In Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _submitLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.r12,
                          ),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : const Text(
                                'Sign In',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ),
                    Gaps.dp24,

                    // Social Auth Buttons
                    SocialAuthButtons(
                      isLoading: isLoading,
                      onGooglePressed: () {
                        context
                            .read<AuthBloc>()
                            .add(const AuthEvent.signInWithGoogleRequested());
                      },
                      onApplePressed: () {
                        context
                            .read<AuthBloc>()
                            .add(const AuthEvent.signInWithAppleRequested());
                      },
                    ),
                    Gaps.dp32,

                    // Sign Up Link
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
                    Gaps.dp16,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
