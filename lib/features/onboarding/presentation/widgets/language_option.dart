import 'package:community_app/core/extensions.dart';
import 'package:flutter/material.dart';

class LanguageOption extends StatelessWidget {
  final String language;
  final bool isSelected;
  final VoidCallback? onTap;

  const LanguageOption(
      {super.key,
      required this.language,
      required this.isSelected,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 8.0.h),
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 36.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                language,
                style: context.textTheme.titleSmall?.copyWith(color: context.colorScheme.primary),
              ),
              Container(
                width: 20.w,
                height: 20.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colorScheme.primary,
                    width: 1,
                  ),
                  color: context.colorScheme.onSecondary,
                ),
                child: isSelected
                    ? Center(
                        child: Container(
                          width: 8.w,
                          height: 8.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: context.colorScheme.primary,
                          ),
                        ),
                      )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
