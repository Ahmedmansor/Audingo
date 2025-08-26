import 'package:flutter/material.dart';
import 'package:audingo/app/theme/app_colors.dart';
import 'package:audingo/common/widgets/svg_asset.dart';
import 'package:audingo/core/extension/text_theme.dart';
import 'package:audingo/localization/localization.dart';
import 'package:audingo/resources/image_paths.dart';

class SearchTextFieldWidget extends StatelessWidget {
  const SearchTextFieldWidget({
    super.key,
    this.textFieldController,
    this.textFieldFocusNode,
    required this.searchFor,
    this.onSubmitted,
    this.onChanged,
    this.enabled = true,
  });

  final TextEditingController? textFieldController;
  final FocusNode? textFieldFocusNode;
  final String searchFor;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: TextField(
        controller: textFieldController,
        focusNode: textFieldFocusNode,
        decoration: InputDecoration(
          enabled: enabled,
          hintText: Localization.keys.searchFor(searchFor),
          hintStyle: context.textTheme.labelMedium!.copyWith(
            color: AppColors.greyForSmallText,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: const SizedBox(
            width: 20,
            height: 20,
            child: Center(
              child: SvgAsset(
                ImagePaths.icSearch,
                iconSize: 20,
              ),
            ),
          ),
          filled: true,
          fillColor: AppColors.gentleGrayLavender,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide.none,
          ),
          contentPadding: EdgeInsets.zero,
        ),
        onSubmitted: onSubmitted,
        onChanged: onChanged,
      ),
    );
  }
}
