import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDimensions {
  const AppDimensions._();

  // Padding & Margin
  static const double paddingXS = 4; // Extra Small Padding
  static const double paddingS = 8; // Small Padding
  static const double paddingM = 16; // Medium Padding
  static const double paddingL = 24; // Large Padding
  static const double paddingXL = 32; // Extra Large Padding

  // Border Radius
  static final double radiusS = 4.r; // Small Radius
  static final double radiusM = 8.r; // Medium Radius
  static final double radiusL = 16.r; // Large Radius
  static final double radiusXL = 24.r; // Extra Large Radius

  // Icon Sizes
  static final double iconXS = 16.w; // Extra Small Icon
  static final double iconS = 20.w; // Small Icon
  static final double iconM = 24.w; // Medium Icon
  static final double iconL = 32.w; // Large Icon

  // Chat Bubble
  static final double messageBubbleRadius = 12.r; // Chat Bubble Radius
  static final double messageMaxWidth = 0.75.sw; // Chat Bubble Max Width
}