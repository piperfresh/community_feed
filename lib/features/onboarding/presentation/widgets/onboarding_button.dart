import 'package:community_app/core/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingButton extends StatelessWidget {
  final Color backgroundColor;
  final String iconAsset;
  final String buttonText;
  final bool isBorderSideAvailable;
  final VoidCallback? onPressed;

  const OnboardingButton({
    super.key,
    required this.backgroundColor,
    required this.iconAsset,
    required this.buttonText,
    this.isBorderSideAvailable = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // debugPrint("Button color: ${context.colorScheme.surface.value}");
    return SizedBox(
      height: 48.h,
      width: 342.w,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: Colors.white,
          side: isBorderSideAvailable
              ? BorderSide(color: context.colorScheme.onSecondary, width: 1)
              : null,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(iconAsset),
            12.sbW,
            Text(
              buttonText,
              style: context.textTheme.bodySmall,
              // style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
