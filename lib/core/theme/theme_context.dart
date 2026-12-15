import 'package:flutter/material.dart';
import 'package:school_notice/core/theme/app_theme.dart';

extension ThemeContext on BuildContext {
  AppSpacing get spacing => Theme.of(this).extension<AppSpacing>()!;

  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}
