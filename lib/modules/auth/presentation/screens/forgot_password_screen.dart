import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/data/utils/email_validator_helper.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_cubit.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_state.dart';
import 'package:audingo/modules/auth/presentation/widgets/auth_header_widget.dart';
import 'package:audingo/modules/auth/presentation/widgets/custom_auth_text_field.dart';
import 'package:audingo/modules/auth/presentation/widgets/modals/auth_toast_helper.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendResetCode() {
    if (_formKey.currentState?.validate() ?? false) {
      context
          .read<ResetPasswordCubit>()
          .sendResetEmail(_emailController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        state.maybeWhen(
          otpSent: (email, remainingSeconds) {
            AuthToastHelper.showOtpSentToast(context, email: email);
            OtpEntryRoute(email: email, isPasswordReset: true).go(context);
          },

          error: (message) {
            AuthToastHelper.showErrorToast(context, message: message);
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
                  const LoginRoute().go(context);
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
                      title: 'Reset Password',
                      subtitle:
                          'Enter your email address to receive a 6-digit verification code.',
                      showLogo: false,
                    ),
                    Gaps.dp32,

                    // Email Field
                    CustomAuthTextField(
                      controller: _emailController,
                      label: 'Email Address',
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
                    Gaps.dp28,

                    // Send Code Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _sendResetCode,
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
                                'Send Verification Code',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    ),
                    Gaps.dp24,

                    // Back to Login Link
                    Center(
                      child: TextButton(
                        onPressed: () {
                          const LoginRoute().go(context);
                        },
                        child: Text(
                          'Back to Login',
                          style: TextStyle(
                            color: isDark
                                ? AppColors.textGrey
                                : AppColors.darkGrey,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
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
