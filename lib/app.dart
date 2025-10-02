import 'package:community_app/core/size_config/size_config.dart';
import 'package:community_app/core/themes/app_themes.dart';
import 'package:community_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

class CommunityApp extends StatelessWidget {
  const CommunityApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context, 390, 844);
    return MaterialApp(
      // theme: AppTheme.lightTheme,
      theme: AppLightTheme().themeData,
      debugShowCheckedModeBanner: false,
      home: const OnboardingScreen(),
    );
  }
}
