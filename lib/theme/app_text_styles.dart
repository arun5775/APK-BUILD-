import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const TextStyle base = TextStyle(
    fontFamily: 'Roboto',
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );

  // Tooltip style
  static const TextStyle tooltip = TextStyle(
    fontSize: 12,
    color: AppColors.tooltipForeground,
    height: 1.3,
  );

  // Search view styles
  static const TextStyle searchTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    maxLines: 3,
    overflow: TextOverflow.ellipsis,
  );

  static const TextStyle searchHint = TextStyle(
    fontSize: 16,
    color: AppColors.searchHintColor,
  );

  // Preference item styles
  static const TextStyle preferenceTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle preferenceSubtitle = TextStyle(
    fontSize: 14,
    color: Colors.black54,
  );
}