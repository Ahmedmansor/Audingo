import 'package:audingo/constants/app_constant.dart';
import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/buttons/custom_general_button.dart';
import 'package:audingo/common/widgets/error/error_dialog.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/core/utils/app_url_launcher.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/dimensions.dart';
import 'package:audingo/resources/gaps.dart';
import 'package:audingo/resources/image_paths.dart';

class WhatsAppCard extends StatelessWidget {
  const WhatsAppCard({super.key});

  static Future<void> openWhatsAppSupport(BuildContext context) async {
    final whatsappUrl = AppConstants.whatsUrl;
    try {
      await AppUrlLauncher.launch(whatsappUrl);
    } catch (e) {
      if (context.mounted) {
        showErrorDialog(
          context,
          ErrorDialogArgs(
            description: Localization.keys.couldNotOpenWhatsapp,
            onOk: () {
              Navigator.of(context).pop();
            },
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            width: 1,
            color: AppColors.platinumGray,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.translucentLightGray.withAlpha(38),
              blurRadius: 4,
              offset: const Offset(-2, 2),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.only(top: 16, bottom: 12, left: 16, right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Localization.keys.NeedHelpWeAreHereForYou,
                style: context.textTheme.titleSmall!.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              Gaps.dp16,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 3,
                    child: Text(
                      Localization.keys.ifYouHaveAnyConcerns,
                      style: context.textTheme.labelMedium!.copyWith(
                        fontWeight: FontWeight.w400,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  Flexible(
                      flex: 1,
                      child: Image.asset(
                        ImagePaths.icWhatsappBig,
                        height: 61,
                        width: 62,
                      )),
                ],
              ),
              Gaps.dp24,
              CustomGeneralButton(
                height: Dimensions.dp36,
                minWidth: 160,
                title: Localization.keys.contactSupport,
                color: AppColors.black,
                textColor: AppColors.white,
                hasBorder: false,
                onPressed: () => openWhatsAppSupport(context),
                borderRadius: Dimensions.dp64,
              )
            ],
          ),
        ),
      ),
    );
  }
}
