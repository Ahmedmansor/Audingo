import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_bloc.dart';
import 'package:audingo/modules/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/common/widgets/loading_indicator_widget.dart';
import 'package:audingo/modules/splash/presentation/widgets/audingo_text_logo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _minSplashTimePassed = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      _minSplashTimePassed = true;
      _handleNavigation(context.read<AuthBloc>().state);
    });
  }

  void _handleNavigation(AuthState state) {
    if (!_minSplashTimePassed) return;

    state.maybeWhen(
      authenticated: (user, isNewUser, isOnboardingCompleted) {
        if (isNewUser || !isOnboardingCompleted) {
          const OnboardingFlowRoute().go(context);
        } else {
          const LayoutRoute().go(context);
        }
      },
      guest: () {
        const LayoutRoute().go(context);
      },
      unauthenticated: () {
        const AuthSplashEntryRoute().go(context);
      },
      orElse: () {
        // If still loading or initial, fallback to AuthSplashEntryRoute
        const AuthSplashEntryRoute().go(context);
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        _handleNavigation(state);
      },
      child: const Scaffold(
        backgroundColor: AppColors.primary,
        body: Stack(
          alignment: Alignment.center,
          children: [
            AudingoTextLogo(color: AppColors.white),
            Column(
              children: [
                Spacer(flex: 3),
                Expanded(
                  child: Center(
                    child: SizedBox(
                      height: 40,
                      child: LoadingIndicatorWidget(
                        color: Colors.white,
                        backgroundColor: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

