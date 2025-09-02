import 'package:audingo/resources/gaps.dart';
import 'package:flutter/material.dart';

class SettingsItem extends StatelessWidget {
  final String text;
  final IconData icon;
  final Widget? widget;
  final VoidCallback? onTap;

  const SettingsItem({
    super.key,
    required this.text,
    required this.icon,
    this.widget,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Row(
            children: [
              Icon(
                icon,
                color: Theme.of(context).iconTheme.color,
                size: 24,
              ),
             Gaps.dp16,
              Expanded(
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
              if (widget != null) widget!,
            ],
          ),
        ),
      ),
    );
  }
}
