import 'package:community_app/core/size_config/size_config.dart';
import 'package:flutter/material.dart';

/// Extension for MediaQuery
extension MediaQueryExtension on BuildContext {
  double get screenHeight => MediaQuery.of(this).size.height;

  double get screenWidth => MediaQuery.of(this).size.width;

  double designHeight(double originalHeight) {
    return screenHeight * (originalHeight / 844);
  }

  double designWidth(double originalWidth) {
    return screenWidth * (originalWidth / 390);
  }
}

/// Extension for responsive sizes
extension ResponsiveSizeExtension on num {
  double get h => SizeConfig.getProportionateScreenHeight(toDouble());

  double get w => SizeConfig.getProportionateScreenWidth(toDouble());

  double get sp => SizeConfig.getProportionateScreenWidth(toDouble());

  SizedBox get sbW => SizedBox(width: w);

  SizedBox get sbH => SizedBox(height: h);
}

/// Extension for BuildContext to access common properties and methods
extension BuildContextExtension on BuildContext {
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  Size get size => mediaQuery.size;

  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  ColorScheme get colorScheme => theme.colorScheme;

  void pop<T extends Object?>([T? result]) {
    return Navigator.of(this).pop(result);
  }

  Future<T?> push<T extends Object?>(Route<T> route) {
    return Navigator.of(this).push(route);
  }

  Future<T?> pushNamed<T extends Object?>(String routeName,
      {Object? arguments}) {
    return Navigator.of(this).pushNamed<T>(routeName, arguments: arguments);
  }
}

/// Extension for asset paths
extension AssetExtension on String {
  String get svg => 'assets/svgs/$this.svg';

  String get png => 'assets/images/$this.png';
}
