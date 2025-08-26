import 'package:audingo/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:audingo/app/navigation/routes.dart';
import 'package:audingo/common/widgets/loading_indicator_widget.dart';
import 'package:audingo/modules/splash/presentation/widgets/audingo_text_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 8000), () {
      if (!mounted) return;
      const LayoutRoute().go(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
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
    );
  }
}
