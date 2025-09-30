import 'package:community_app/core/size_config/size_config.dart';
import 'package:community_app/core/themes/app_themes.dart';
import 'package:community_app/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context, 390, 844);
    return MaterialApp(
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const OnboardingScreen(),
    );
  }
}
