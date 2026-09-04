import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/data/utils/email_validator_helper.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_cubit.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_state.dart';
import 'package:audingo/modules/auth/presentation/widgets/auth_header_widget.dart';
import 'package:audingo/modules/auth/presentation/widgets/custom_auth_text_field.dart';
import 'package:audingo/modules/auth/presentation/widgets/modals/auth_toast_helper.dart';
import 'package:audingo/modules/auth/presentation/widgets/modals/password_reset_success_modal.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  final String email;
  final String token;

  const CreateNewPasswordScreen({
    super.key,
    required this.email,
    required this.token,
  });

  @override
  State<CreateNewPasswordScreen> createState() =>
      _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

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
    _passwordController.removeListener(_onPasswordChanged);
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submitNewPassword() {
    if (_formKey.currentState?.validate() ?? false) {
      context
          .read<ResetPasswordCubit>()
          .createNewPassword(_passwordController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        state.maybeWhen(
          passwordUpdatedSuccess: () {
            PasswordResetSuccessModal.show(
              context,
              onGoToLogin: () {
                const LoginRoute().go(context);
              },
            );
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
                      title: 'Create New Password',
                      subtitle:
                          'Your new password must be at least 8 characters and contain letters and numbers.',
                      showLogo: false,
                    ),
                    Gaps.dp28,

                    // New Password Field
                    CustomAuthTextField(
                      controller: _passwordController,
                      label: 'New Password',
                      hint: 'Enter your new password',
                      prefixIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      enabled: !isLoading,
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
                    Gaps.dp16,

                    // Password Requirements Checklist
                    if (_passwordReqs != null) ...[
                      _buildRequirementsChecklist(_passwordReqs!, isDark),
                      Gaps.dp20,
                    ],

                    // Confirm Password Field
                    CustomAuthTextField(
                      controller: _confirmPasswordController,
                      label: 'Confirm New Password',
                      hint: 'Re-enter your new password',
                      prefixIcon: Icons.lock_outline_rounded,
                      isPassword: true,
                      enabled: !isLoading,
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
                    Gaps.dp32,

                    // Update Password Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : _submitNewPassword,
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
                                'Update Password',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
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

  Widget _buildRequirementsChecklist(
    PasswordRequirements reqs,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkThemeSecondary
            : AppColors.offWhiteLightGrey.withValues(alpha: 0.5),
        borderRadius: AppRadius.r12,
        border: Border.all(
          color: isDark ? AppColors.darkThemeBorder : AppColors.dividerColor,
        ),
      ),
      child: Column(
        children: [
          _buildCheckItem('At least 8 characters', reqs.hasMinLength),
          Gaps.dp6,
          _buildCheckItem('At least 1 uppercase letter', reqs.hasUppercase),
          Gaps.dp6,
          _buildCheckItem('At least 1 lowercase letter', reqs.hasLowercase),
          Gaps.dp6,
          _buildCheckItem('At least 1 number', reqs.hasNumber),
        ],
      ),
    );
  }

  Widget _buildCheckItem(String label, bool satisfied) {
    return Row(
      children: [
        Icon(
          satisfied
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          size: 16,
          color: satisfied ? AppColors.successColor : AppColors.textGrey,
        ),
        Gaps.dp8,
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: satisfied ? FontWeight.w600 : FontWeight.normal,
            color: satisfied ? AppColors.successColor : AppColors.textGrey,
          ),
        ),
      ],
    );
  }
}
