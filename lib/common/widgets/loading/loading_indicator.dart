import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:audingo/app/theme/app_colors.dart';

class EasyLoader extends StatelessWidget {
  const EasyLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withAlpha(100),
      child: Center(
        child: Container(
          margin: const EdgeInsets.all(16),
          height: 90,
          width: 300,
          decoration: BoxDecoration(
              color: AppColors.primary,
              border: Border.all(color: Colors.white),
              borderRadius: const BorderRadius.all(Radius.circular(10))),
          child: Row(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: SpinKitCircle(color: Colors.white),
              ),
              Text(
                'Loading',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.white),
              ),
              DefaultTextStyle(
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.white),
                child: AnimatedTextKit(
                  repeatForever: true,
                  animatedTexts: [
                    TyperAnimatedText('...',
                        speed: const Duration(milliseconds: 500)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
