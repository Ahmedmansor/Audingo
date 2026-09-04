import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/fields/app_input_field.dart';
import 'package:audingo/common/widgets/fields/password_input.dart';

import 'package:audingo/modules/auth/data/utils/email_validator_helper.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_bloc.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_event.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_state.dart';
import 'package:audingo/modules/auth/presentation/widgets/auth_header_widget.dart';
import 'package:audingo/modules/auth/presentation/widgets/modals/account_exists_modal.dart';
import 'package:audingo/modules/auth/presentation/widgets/modals/auth_toast_helper.dart';

import 'package:audingo/modules/auth/presentation/widgets/social_auth_buttons.dart';
import 'package:audingo/resources/gaps.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  PasswordRequirements? _passwordReqs;


  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() {
    setState(() {
      _passwordReqs =
          EmailValidatorHelper.checkPasswordRequirements(_passwordController.text);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.removeListener(_onPasswordChanged);
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool _agreeToTerms = true;

  void _submitSignUp() {
    if (!_agreeToTerms) {
      AuthToastHelper.showErrorToast(
        context,
        message: 'Please agree to the Terms and Privacy Policy',
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            AuthEvent.signUpRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text,
              fullName: _nameController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(

      listener: (context, state) {
        state.maybeWhen(
          signUpSuccess: (user) {
            const OnboardingFlowRoute().go(context);
          },

          authenticated: (user, isNewUser, isOnboardingCompleted) {
            if (isNewUser || !isOnboardingCompleted) {
              const OnboardingFlowRoute().go(context);
            } else {
              const LayoutRoute().go(context);
            }
          },
          error: (message, _) {
            if (message.toLowerCase().contains('already exists') ||
                message.toLowerCase().contains('already registered')) {
              AccountExistsModal.show(
                context,
                onGoToLogin: () {
                  const LoginRoute().go(context);
                },
              );
            } else {
              AuthToastHelper.showErrorToast(context, message: message);
            }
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
          backgroundColor: const Color(0xFF140D06),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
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
          body: Stack(
            children: [
              // Ambient warm glowing background circles
              Positioned(
                top: -60,
                left: -60,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFFA726).withValues(alpha: 0.12),
                  ),
                ),
              ),
              Positioned(
                bottom: -80,
                right: -60,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFB8C00).withValues(alpha: 0.08),
                  ),
                ),
              ),

              // Main form content
              SafeArea(
                child: SingleChildScrollView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xEE221B14),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.07),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.5),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 26),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AuthHeaderWidget(
                            title: 'Create Account',
                            subtitle:
                                'Join Audingo and start your journey.',
                            showLogo: false,
                          ),
                          Gaps.dp24,

                          // Full Name Field
                          AppInputField(
                            controller: _nameController,
                            labelText: 'Full Name',
                            hintText: 'John Doe',
                            keyboardType: TextInputType.name,
                            enabled: !isLoading,
                            borderRadius: BorderRadius.circular(10),
                            prefixIcon: const Icon(
                              Icons.person_outline_rounded,
                              color: Color(0xFF9CA3AF),
                              size: 20,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your full name';
                              }
                              if (value.trim().length < 2) {
                                return 'Name must be at least 2 characters';
                              }
                              return null;
                            },
                          ),
                          Gaps.dp16,

                          // Email Field
                          AppInputField(
                            controller: _emailController,
                            labelText: 'Email',
                            hintText: 'john@example.com',
                            keyboardType: TextInputType.emailAddress,
                            enabled: !isLoading,
                            borderRadius: BorderRadius.circular(10),
                            prefixIcon: const Icon(
                              Icons.mail_outline_rounded,
                              color: Color(0xFF9CA3AF),
                              size: 20,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter your email';
                              }
                              if (!EmailValidatorHelper.isValidFormat(value)) {
                                return 'Please enter a valid email address';
                              }
                              if (EmailValidatorHelper.isDisposable(value)) {
                                return 'Disposable email addresses are not allowed';
                              }
                              return null;
                            },
                          ),
                          Gaps.dp16,

                          // Password Field
                          PasswordInput(
                            passwordController: _passwordController,
                            labelText: 'Password',
                            hintText: '••••••••',
                            obscureText: _obscurePassword,
                            callback: () {
                              setState(() =>
                                  _obscurePassword = !_obscurePassword);
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a password';
                              }
                              if (value.length < 8) {
                                return 'Password must be at least 8 characters';
                              }
                              return null;
                            },
                          ),

                          // Password Strength Indicator (3-segments matching Stitch)
                          if (_passwordController.text.isNotEmpty &&
                              _passwordReqs != null) ...[
                            Gaps.dp8,
                            _buildPasswordStrengthIndicator(_passwordReqs!),
                          ],
                          Gaps.dp16,

                          // Confirm Password Field
                          PasswordInput(
                            passwordController: _confirmPasswordController,
                            labelText: 'Confirm Password',
                            hintText: '••••••••',
                            obscureText: _obscureConfirmPassword,
                            callback: () {
                              setState(() => _obscureConfirmPassword =
                                  !_obscureConfirmPassword);
                            },
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please confirm your password';
                              }
                              if (value != _passwordController.text) {
                                return 'Passwords do not match';
                              }
                              return null;
                            },
                          ),
                          Gaps.dp16,

                          // Terms Checkbox
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 22,
                                width: 22,
                                child: Checkbox(
                                  value: _agreeToTerms,
                                  activeColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  side: const BorderSide(
                                    color: Color(0xFF6A6A6A),
                                    width: 1.5,
                                  ),
                                  onChanged: (val) {
                                    setState(
                                        () => _agreeToTerms = val ?? false);
                                  },
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    text: 'I agree to the ',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(0xFFB0AAA4),
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'Terms',
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const TextSpan(text: ' & '),
                                      TextSpan(
                                        text: 'Privacy Policy',
                                        style: TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const TextSpan(text: '.'),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Gaps.dp24,

                          // Submit Button with arrow matching Stitch
                          InkWell(
                            onTap: isLoading ? null : _submitSignUp,
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: double.infinity,
                              height: 50,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFFA726)
                                        .withValues(alpha: 0.35),
                                    blurRadius: 14,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: isLoading
                                    ? const SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                  Colors.black),
                                        ),
                                      )
                                    : const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Create Account',
                                            style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              color: Color(0xFF140D06),
                                            ),
                                          ),
                                          SizedBox(width: 8),
                                          Icon(
                                            Icons.arrow_forward_rounded,
                                            color: Color(0xFF140D06),
                                            size: 20,
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                          Gaps.dp20,

                          // Social Auth Buttons

                          SocialAuthButtons(
                            isLoading: isLoading,
                            onGooglePressed: () {
                              context.read<AuthBloc>().add(
                                  const AuthEvent.signInWithGoogleRequested());
                            },
                            onApplePressed: () {
                              context.read<AuthBloc>().add(
                                  const AuthEvent.signInWithAppleRequested());
                            },
                          ),
                          Gaps.dp24,

                          // Already Have Account Link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Already have an account?',
                                style: TextStyle(
                                  color: Color(0xFF9CA3AF),
                                  fontSize: 13,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  const LoginRoute().go(context);
                                },
                                child: const Text(
                                  'Log In',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPasswordStrengthIndicator(PasswordRequirements reqs) {
    final score = reqs.strengthScore;
    final isWeak = score > 0;
    final isMed = score >= 0.5;
    final isStrong = score >= 0.8;

    String label = 'Weak';
    Color labelColor = const Color(0xFFBA3B46);
    if (isStrong) {
      label = 'Strong';
      labelColor = const Color(0xFF68B866);
    } else if (isMed) {
      label = 'Medium';
      labelColor = const Color(0xFFFFA726);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: isWeak
                      ? const Color(0xFFBA3B46)
                      : const Color(0xFF382F25),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: isMed
                      ? const Color(0xFFFFA726)
                      : const Color(0xFF382F25),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: isStrong
                      ? const Color(0xFF68B866)
                      : const Color(0xFF382F25),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: labelColor,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

