import 'package:community_app/core/extensions.dart';
import 'package:community_app/features/onboarding/presentation/widgets/language_option.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

final languageSelectionNotifier = ValueNotifier<String>('English');

class LanguageSelectorButton extends StatelessWidget {
  const LanguageSelectorButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<String> languages = [
      'English',
      'Español',
      'Français',
      'German',
      'Chinese',
      'Japanese',
      'Korean'
    ];
    return Center(
      child: InkWell(
        onTap: () {
          showModalBottomSheet(
            backgroundColor: context.colorScheme.onSecondary,
            context: context,
            builder: (context) {
              return Container(
                height: 435.h,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: context.colorScheme.onSecondary,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40.w),
                      topRight: Radius.circular(40.w),
                    )),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    12.sbH,
                    Container(
                      width: 52.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(5.w)),
                        border: Border.all(
                          width: 4.w,
                          color: context.colorScheme.onPrimary.withOpacity(0.1),
                        ),
                      ),
                    ),
                    23.sbH,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Select your preferred language',
                            style: context.textTheme.titleSmall
                                ?.copyWith(color: context.colorScheme.primary),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.pop();
                            },
                            child: SvgPicture.asset('x'.svg),
                          ),
                        ],
                      ),
                    ),
                    23.sbH,
                    Divider(
                      thickness: 1.w,
                      color: context.colorScheme.onPrimary.withOpacity(0.1),
                    ),
                    24.sbW,
                    Expanded(
                      child: ValueListenableBuilder(
                          valueListenable: languageSelectionNotifier,
                          builder: (context, selectedLanguage, child) {
                            return ListView.builder(
                              itemCount: languages.length,
                              shrinkWrap: true,
                              itemBuilder: (context, index) {
                                final language = languages[index];
                                return LanguageOption(
                                  language: language,
                                  isSelected: selectedLanguage == language,
                                  onTap: () {
                                    languageSelectionNotifier.value = language;
                                    context.pop();
                                  },
                                );
                              },
                            );
                          }),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Container(
          height: 32.h,
          width: 120.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(20.w)),
            border: Border.all(
              color: context.colorScheme.onSecondary,
              width: 1.0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ValueListenableBuilder(
                  builder: (context, value, child) {
                    if (value == 'English') {
                      return Text('$value (US)',
                          style: context.textTheme.bodySmall);
                    }
                    return Text(value, style: context.textTheme.bodySmall);
                  },
                  valueListenable: languageSelectionNotifier,
                ),
                SvgPicture.asset(
                  'arrow_down'.svg,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
