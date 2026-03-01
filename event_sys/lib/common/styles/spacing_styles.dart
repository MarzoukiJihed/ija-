import 'package:flutter/material.dart';
import '../../utils/constants/sizes.dart';

/// A class that contains all the spacing styles used in the app
class ESpacingStyles{
  /// A padding that takes the app bar height into account to make sure the content is not hidden by the app bar
  static EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: ESizes.appBarHeight,
    left: ESizes.defaultSpace,
    right: ESizes.defaultSpace,
    bottom: ESizes.defaultSpace,
  );
}