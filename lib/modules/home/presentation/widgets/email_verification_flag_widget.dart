import 'dart:async';
import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/localization/localization.dart';
import 'package:flutter/material.dart';


class EmailVerificationFlagWidget extends StatefulWidget {
  final String email;
  final DateTime? createdAt;
  final VoidCallback onDismiss;

  const EmailVerificationFlagWidget({
    super.key,
    required this.email,
    required this.createdAt,
    required this.onDismiss,
  });

  @override
  State<EmailVerificationFlagWidget> createState() =>
      _EmailVerificationFlagWidgetState();
}

class _EmailVerificationFlagWidgetState
    extends State<EmailVerificationFlagWidget> {
  Timer? _countdownTimer;
  Duration _remaining = const Duration(hours: 48);

  @override
  void initState() {
    super.initState();
    _updateRemainingTime();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        _updateRemainingTime();
      }
    });
  }

  void _updateRemainingTime() {
    final created = widget.createdAt ?? DateTime.now();
    final deadline = created.add(const Duration(hours: 48));
    final diff = deadline.difference(DateTime.now());
    setState(() {
      _remaining = diff.isNegative ? Duration.zero : diff;
    });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  String _formatTime() {
    if (_remaining == Duration.zero) {
      return '00h : 00m : 00s';
    }
    final hours = _remaining.inHours;
    final minutes = _remaining.inMinutes.remainder(60);
    final seconds = _remaining.inSeconds.remainder(60);
    return '${hours}h : ${minutes.toString().padLeft(2, '0')}m : ${seconds.toString().padLeft(2, '0')}s';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0x28FFA726),
            Color(0xF01E1810),
          ],
        ),
        border: Border.all(
          color: const Color(0xFFFFA726).withValues(alpha: 0.45),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFA726).withValues(alpha: 0.12),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Row: Icon + Title + Pending Badge
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFA726).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFFFFA726).withValues(alpha: 0.4),
                        ),
                      ),
                      child: const Icon(
                        Icons.mark_email_unread_outlined,
                        color: Color(0xFFFFA726),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                Localization.keys.verifyYourEmail,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFFFDE68A),
                                  letterSpacing: -0.2,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFA726)
                                      .withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                    color: const Color(0xFFFFA726)
                                        .withValues(alpha: 0.35),
                                  ),
                                ),
                                child: Text(
                                  Localization.keys.pending,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFFBBF24),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Text(
                            Localization.keys.verifyEmailBannerSubtitle,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFFD1D5DB),
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 20), // Space for dismiss 'X'
                  ],
                ),
                const SizedBox(height: 14),

                // Divider line
                Container(
                  height: 1,
                  color: const Color(0xFFFFA726).withValues(alpha: 0.2),
                ),
                const SizedBox(height: 12),

                // Interactive Actions + Expiry Countdown
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Verify Now Button
                    InkWell(
                      onTap: () {
                        OtpEntryRoute(
                          email: widget.email,
                          isPasswordReset: false,
                        ).push(context);
                      },

                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFF59E0B),
                              Color(0xFFD97706),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFF59E0B)
                                  .withValues(alpha: 0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              Localization.keys.verifyNow,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0F0E0D),
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.arrow_forward_rounded,
                              size: 14,
                              color: Color(0xFF0F0E0D),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Countdown Expiration Display
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.timer_outlined,
                              size: 11,
                              color: Color(0xFFFFA726),
                            ),
                            const SizedBox(width: 3),
                            Text(
                              Localization.keys.expiresIn,
                              style: const TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.6,
                                color: Color(0xFF9CA3AF),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 3),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFA726)
                                .withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: const Color(0xFFFFA726)
                                  .withValues(alpha: 0.25),
                            ),
                          ),
                          child: Text(
                            _formatTime(),
                            style: const TextStyle(
                              fontFamily: 'Courier',
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFFFA726),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Dismiss X Button
          Positioned(
            top: 10,
            right: 10,
            child: IconButton(
              icon: const Icon(
                Icons.close_rounded,
                size: 18,
                color: Color(0xFF9CA3AF),
              ),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              splashRadius: 18,
              onPressed: widget.onDismiss,
            ),
          ),
        ],
      ),
    );
  }
}
