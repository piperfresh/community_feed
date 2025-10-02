import 'package:community_app/core/extensions.dart';
import 'package:community_app/features/community_feed/presentation/screens/community_feed_screen.dart';
import 'package:community_app/features/onboarding/presentation/widgets/language_selector_button.dart';
import 'package:community_app/features/onboarding/presentation/widgets/onboarding_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  void initState() {
    super.initState();
    setOrientation();
  }

  void setOrientation() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('Onboarding_Image'.png),
            fit: BoxFit.cover,
          ),
          gradient: LinearGradient(
            colors: [
              context.colorScheme.tertiary.withOpacity(0.0),
              context.colorScheme.tertiary,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.0, 1.0],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            48.sbH,
            const LanguageSelectorButton(),
            const Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Connect with \nyour community \nwherever you are',
                    style: context.textTheme.titleLarge,
                  ),
                  20.sbH,
                  OnboardingButton(
                    backgroundColor: context.colorScheme.onPrimaryContainer,
                    iconAsset: 'apple'.svg,
                    buttonText: 'Continue with Apple ID',
                    onPressed: () {},
                  ),
                  8.sbH,
                  OnboardingButton(
                    backgroundColor: context.colorScheme.onSurface,
                    iconAsset: 'google'.svg,
                    buttonText: 'Continue with Google',
                    onPressed: () {},
                  ),
                  8.sbH,
                  OnboardingButton(
                    backgroundColor: context.colorScheme.surfaceContainerHighest,
                    iconAsset: 'email'.svg,
                    buttonText: 'Continue with E-mail',
                    isBorderSideAvailable: true,
                    onPressed: () {
                      context.push(
                        MaterialPageRoute(
                          builder: (context) => const CommunityFeedScreen(),
                        ),
                      );
                    },
                  ),
                  20.sbH,
                  Center(
                    child: Text(
                      'By signing up, you accept the Terms of Use and \nPrivacy Policy of how we process your data.',
                      textAlign: TextAlign.center,
                      style: context.textTheme.titleSmall
                          ?.copyWith(fontSize: 12.sp),
                    ),
                  ),
                  30.sbH,
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
