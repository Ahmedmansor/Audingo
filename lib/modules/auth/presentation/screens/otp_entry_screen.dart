import 'dart:async';
import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';

import 'package:audingo/modules/auth/presentation/bloc/auth_bloc.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_event.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_cubit.dart';
import 'package:audingo/modules/auth/presentation/cubits/reset_password/reset_password_state.dart';
import 'package:audingo/modules/auth/presentation/widgets/auth_header_widget.dart';
import 'package:audingo/modules/auth/presentation/widgets/modals/auth_toast_helper.dart';
import 'package:audingo/resources/app_radius.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpEntryScreen extends StatefulWidget {
  final String email;
  final bool isPasswordReset;

  const OtpEntryScreen({
    super.key,
    required this.email,
    this.isPasswordReset = false,
  });

  @override
  State<OtpEntryScreen> createState() => _OtpEntryScreenState();
}

class _OtpEntryScreenState extends State<OtpEntryScreen> {
  final _otpController = TextEditingController();
  final _errorController = StreamController<ErrorAnimationType>();

  Timer? _timer;
  int _cooldownSeconds = 60; // 60-second Resend Cooldown

  @override
  void initState() {
    super.initState();
    context.read<ResetPasswordCubit>().setEmail(widget.email);
    // Smartly query cooldown seconds from server
    context
        .read<ResetPasswordCubit>()
        .checkStatus(widget.email)
        .then((seconds) {
      if (mounted) {
        _startCooldownTimer(seconds);
      }
    });
  }

  void _startCooldownTimer([int initialSeconds = 60]) {
    _timer?.cancel();
    _cooldownSeconds = initialSeconds;
    if (_cooldownSeconds <= 0) {
      if (mounted) setState(() {});
      return;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_cooldownSeconds > 0) {
        setState(() {
          _cooldownSeconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  String _formatTime(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _otpController.dispose();
    _errorController.close();
    super.dispose();
  }

  void _verifyOtp(String code) {
    if (code.length == 6) {
      context.read<ResetPasswordCubit>().verifyOtp(code, email: widget.email);
    }
  }

  void _handleResend() {
    if (_cooldownSeconds <= 0) {
      context.read<ResetPasswordCubit>().resendOtp(email: widget.email);
      AuthToastHelper.showOtpSentToast(context, email: widget.email);
      _startCooldownTimer(60);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
      listener: (context, state) {
        state.maybeWhen(
          otpSent: (email, _) {
            _startCooldownTimer(60);
          },

          otpVerified: (email, token) async {
            if (widget.isPasswordReset) {
              CreateNewPasswordRoute(email: email, token: token).go(context);
            } else {
              // Account Email Verification from the Discover Banner
              context.read<AuthBloc>().add(const AuthEvent.checkAuthStatus());
              if (context.mounted) {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  const LayoutRoute().go(context);
                }
              }
            }

          },
          error: (message) {
            _errorController.add(ErrorAnimationType.shake);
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
                  if (widget.isPasswordReset) {
                    const ForgotPasswordRoute().go(context);
                  } else {
                    const LayoutRoute().go(context);
                  }
                }
              },

            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AuthHeaderWidget(
                    title: 'Enter OTP Code',
                    subtitle:
                        'We sent a 6-digit verification code to:\n${widget.email}',
                    showLogo: false,
                  ),
                  Gaps.dp32,

                  // Pin Code Input
                  PinCodeTextField(
                    appContext: context,
                    length: 6,
                    controller: _otpController,
                    errorAnimationController: _errorController,
                    autoDisposeControllers: false,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    animationType: AnimationType.fade,
                    animationDuration: const Duration(milliseconds: 200),
                    enableActiveFill: true,
                    textStyle: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: isDark ? AppColors.white : AppColors.black,
                    ),
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: AppRadius.r12,
                      fieldHeight: 56,
                      fieldWidth: 46,
                      borderWidth: 1.5,
                      activeColor: AppColors.primary,
                      selectedColor: AppColors.primary,
                      inactiveColor: isDark
                          ? AppColors.darkThemeBorder
                          : AppColors.dividerColor,
                      activeFillColor: isDark
                          ? AppColors.darkThemeSecondary
                          : AppColors.white,
                      selectedFillColor: isDark
                          ? AppColors.darkThemeSecondary
                          : AppColors.white,
                      inactiveFillColor: isDark
                          ? AppColors.darkThemeSecondary
                          : AppColors.offWhiteLightGrey.withValues(alpha: 0.5),
                      errorBorderColor: AppColors.errorColor,
                    ),
                    onChanged: (value) {},
                    onCompleted: _verifyOtp,
                  ),
                  Gaps.dp16,

                  // Security Notice: Valid for 15 minutes
                  Center(
                    child: Text(
                      Localization.keys.codeValid15Minutes,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isDark ? AppColors.textGrey : AppColors.darkGrey,
                      ),
                    ),
                  ),
                  Gaps.dp32,

                  // Verify Button
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () => _verifyOtp(_otpController.text),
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
                          : Text(
                              Localization.keys.verifyCode,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                              ),
                            ),
                    ),
                  ),
                  Gaps.dp24,

                  // Resend Code Option with 60s Cooldown
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          Localization.keys.didntReceiveCode,
                          style: TextStyle(
                            color: isDark
                                ? AppColors.textGrey
                                : AppColors.darkGrey,
                            fontSize: 14,
                          ),
                        ),
                        if (_cooldownSeconds > 0)
                          Text(
                            Localization.keys
                                .resendInTime(_formatTime(_cooldownSeconds)),
                            style: TextStyle(
                              color: isDark ? AppColors.white : AppColors.black,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          )
                        else
                          InkWell(
                            onTap: isLoading ? null : _handleResend,
                            child: Text(
                              Localization.keys.resendCode,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
