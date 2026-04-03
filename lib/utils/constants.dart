import 'package:flutter/material.dart';

// 应用名称
class AppStrings {
  static const String appName = '小众点评';
  static const String appSubtitle = '发现同好的秘密地图';
  static const String login = '登录';
  static const String register = '注册';
  static const String forgotPassword = '忘记密码';
  static const String guestMode = '游客模式进入';
  static const String phone = '手机号';
  static const String password = '密码';
  static const String verifyCode = '验证码';
  static const String demoCode = '演示验证码: 123456';
  static const String getCode = '获取验证码';
  static const String confirm = '确定';
  static const String cancel = '取消';
  static const String back = '返回';
  static const String logout = '退出登录';
  static const String createPost = '发布推荐';
  static const String myRecommendations = '我的推荐';
  static const String settings = '设置';
}

// 颜色配置
class AppColors {
  // 主色调
  static const Color accent = Color(0xFFa78bfa);
  static const Color accentLight = Color(0xFFc4b5fd);
  
  // 深色模式
  static const Color darkBg = Color(0xFF0d0d0d);
  static const Color darkCard = Color(0xFF141414);
  static const Color darkSurface = Color(0xFF1a1a1a);
  static const Color darkTextPrimary = Color(0xFFffffff);
  static const Color darkTextSecondary = Color(0xFF888888);
  static const Color darkTextMuted = Color(0xFF555555);
  static const Color darkBorder = Color(0xFF2a2a2a);
  
  // 浅色模式
  static const Color lightBg = Color(0xFFf5f5f5);
  static const Color lightCard = Color(0xFFffffff);
  static const Color lightSurface = Color(0xFFf0f0f0);
  static const Color lightTextPrimary = Color(0xFF1a1a1a);
  static const Color lightTextSecondary = Color(0xFF666666);
  static const Color lightTextMuted = Color(0xFF999999);
  static const Color lightBorder = Color(0xFFe0e0e0);
}

// 主题配置
class AppThemes {
  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.accent,
    scaffoldBackgroundColor: AppColors.lightBg,
    cardColor: AppColors.lightCard,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.lightTextPrimary),
      bodyMedium: TextStyle(color: AppColors.lightTextSecondary),
      bodySmall: TextStyle(color: AppColors.lightTextMuted),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.accent,
    scaffoldBackgroundColor: AppColors.darkBg,
    cardColor: AppColors.darkCard,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.darkTextPrimary),
      bodyMedium: TextStyle(color: AppColors.darkTextSecondary),
      bodySmall: TextStyle(color: AppColors.darkTextMuted),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16),
      ),
    ),
  );
}

// 尺寸配置
class AppSizes {
  static const double paddingSmall = 8;
  static const double paddingMedium = 16;
  static const double paddingLarge = 24;
  static const double paddingXLarge = 30;
  
  static const double borderRadiusSmall = 8;
  static const double borderRadiusMedium = 12;
  static const double borderRadiusLarge = 16;
  
  static const double inputHeight = 56;
  static const double buttonHeight = 56;
  
  static const double iconSizeSmall = 18;
  static const double iconSizeMedium = 20;
  static const double iconSizeLarge = 24;
  
  static const double cardWidth = 320;
  static const double cardHeight = 480;
}