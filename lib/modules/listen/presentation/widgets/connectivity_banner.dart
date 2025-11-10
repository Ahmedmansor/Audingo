import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:fimber/fimber.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/localization/localization.dart';

/// Global connectivity banner that shows internet connectivity status
/// - Shows "Offline" (grey) banner when internet is lost (persistent)
/// - Shows "Online" (green) banner when internet is restored (animated, temporary)
/// - Non-intrusive overlay that doesn't push content down
/// - Chrome-like design with smooth left-to-right animations
class GlobalConnectivityBanner extends StatefulWidget {
  final Widget child;

  const GlobalConnectivityBanner({
    super.key,
    required this.child,
  });

  @override
  State<GlobalConnectivityBanner> createState() =>
      _GlobalConnectivityBannerState();
}

class _GlobalConnectivityBannerState extends State<GlobalConnectivityBanner>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  // Constants
  static const Duration _animationDuration = Duration(milliseconds: 400);
  static const Duration _reverseAnimationDuration = Duration(milliseconds: 300);
  static const Duration _onlineBannerDisplayDuration = Duration(seconds: 3);

  static const double _bannerHeight = 28.0;
  static const double _bannerPaddingHorizontal = 12.0;
  static const double _bannerPaddingVertical = 6.0;
  static const double _iconSize = 14.0;
  static const double _iconSpacing = 5.0;
  static const double _borderRadius = 4.0;
  static const double _elevation = 3.0;
  static const double _shadowBlurRadius = 6.0;
  static const double _shadowOffset = 2.0;

  static const Offset _slideAnimationStart = Offset(-1.0, 0.0);
  static const Offset _slideAnimationEnd = Offset.zero;

  // Dependencies
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  // State
  bool _hasInternet = true;
  bool _showOfflineBanner = false;
  bool _showOnlineBanner = false;
  bool _isInitialized = false;
  bool _isFirstCheck = true;

  // Animations
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _initConnectivity());
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: _animationDuration,
      reverseDuration: _reverseAnimationDuration,
    );

    _slideAnimation = Tween<Offset>(
      begin: _slideAnimationStart,
      end: _slideAnimationEnd,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      reverseCurve: const Interval(0.0, 0.4, curve: Curves.easeIn),
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.95,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeInBack,
    ));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _isInitialized) {
      _checkConnectivity();
    }
  }

  Future<void> _initConnectivity() async {
    if (!mounted) return;

    _isInitialized = true;
    await _checkConnectivity();

    _connectivitySubscription?.cancel();
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      _handleConnectivityChange,
    );
  }

  Future<void> _checkConnectivity() async {
    try {
      final result = await _connectivity.checkConnectivity();
      _handleConnectivityChange(result);
    } catch (e) {
      Fimber.e('Error checking connectivity: $e');
    }
  }

  void _handleConnectivityChange(List<ConnectivityResult> result) {
    if (!mounted || !_isInitialized) return;

    final hasInternet = _hasActiveConnection(result);

    if (_isFirstCheck) {
      _isFirstCheck = false;
      _handleInitialState(hasInternet);
      return;
    }

    _handleStateChange(hasInternet);
  }

  void _handleInitialState(bool hasInternet) {
    if (!hasInternet) {
      setState(() {
        _hasInternet = false;
        _showOfflineBanner = true;
        _showOnlineBanner = false;
      });
      _animationController.forward();
    } else {
      setState(() {
        _hasInternet = true;
      });
    }
  }

  void _handleStateChange(bool hasInternet) {
    if (!_hasInternet && hasInternet) {
      _displayOnlineBanner();
    } else if (_hasInternet && !hasInternet) {
      _displayOfflineBanner();
    }
  }

  void _displayOnlineBanner() {
    setState(() {
      _hasInternet = true;
      _showOfflineBanner = false;
      _showOnlineBanner = true;
    });

    _animationController.forward();

    Future.delayed(_onlineBannerDisplayDuration, () {
      if (mounted && _showOnlineBanner) {
        _animationController.reverse().then((_) {
          if (mounted) {
            setState(() {
              _showOnlineBanner = false;
            });
          }
        });
      }
    });
  }

  void _displayOfflineBanner() {
    setState(() {
      _hasInternet = false;
      _showOfflineBanner = true;
      _showOnlineBanner = false;
    });

    _animationController.stop();
    _animationController.reset();
    _animationController.forward();
  }

  bool _hasActiveConnection(List<ConnectivityResult> result) {
    return result.any((r) =>
        r == ConnectivityResult.mobile ||
        r == ConnectivityResult.wifi ||
        r == ConnectivityResult.ethernet);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _connectivitySubscription?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        widget.child,
        if (_showOfflineBanner) _buildOfflineBanner(context, statusBarHeight),
        if (_showOnlineBanner) _buildOnlineBanner(context, statusBarHeight),
      ],
    );
  }

  Widget _buildOfflineBanner(BuildContext context, double topPosition) {
    return Positioned(
      top: topPosition,
      left: 0,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: _slideAnimationStart,
          end: _slideAnimationEnd,
        ).animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeOutCubic,
        )),
        child: _buildBannerContainer(
          context: context,
          color: AppColors.darkGrey,
          icon: Icons.wifi_off,
          iconColor: AppColors.white.withOpacity(0.7),
          text: Localization.keys.noInternet,
          shadowColor: AppColors.black.withOpacity(0.15),
        ),
      ),
    );
  }

  Widget _buildOnlineBanner(BuildContext context, double topPosition) {
    return Positioned(
      top: topPosition,
      left: 0,
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: _buildBannerContainer(
              context: context,
              color: AppColors.successColorBg,
              icon: Icons.wifi,
              iconColor: AppColors.white,
              text: Localization.keys.backOnline,
              shadowColor: AppColors.successColorBg.withOpacity(0.25),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBannerContainer({
    required BuildContext context,
    required Color color,
    required IconData icon,
    required Color iconColor,
    required String text,
    required Color shadowColor,
  }) {
    return Material(
      elevation: _elevation,
      shadowColor: shadowColor,
      color: Colors.transparent,
      child: Container(
        height: _bannerHeight,
        padding: const EdgeInsets.symmetric(
          horizontal: _bannerPaddingHorizontal,
          vertical: _bannerPaddingVertical,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(_borderRadius),
            bottomRight: Radius.circular(_borderRadius),
          ),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              blurRadius: _shadowBlurRadius,
              offset: const Offset(_shadowOffset, _shadowOffset),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: _iconSize,
              color: iconColor,
            ),
            const SizedBox(width: _iconSpacing),
            Text(
              text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: iconColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.1,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
