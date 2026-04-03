import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/constants.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = isDark ? AppColors.dark : AppColors.light;
    final user = context.watch<AuthProvider>().user;
    final themeProvider = context.watch<ThemeProvider>();

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        backgroundColor: colors.bg,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('个人中心', style: TextStyle(color: colors.textPrimary)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          child: Column(
            children: [
              // 头像和用户名
              CircleAvatar(
                radius: 50,
                backgroundColor: AppColors.accent.withOpacity(0.2),
                child: Text(
                  user?.name.substring(0, 1) ?? '游',
                  style: const TextStyle(
                    fontSize: 32,
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                user?.name ?? '游客',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: colors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                user?.phone ?? '',
                style: TextStyle(
                  fontSize: 14,
                  color: colors.textSecondary,
                ),
              ),
              const SizedBox(height: 32),
              
              // 设置项
              _buildSettingItem(
                icon: Icons.dark_mode_outlined,
                title: '深色模式',
                trailing: Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (_) => themeProvider.toggleTheme(),
                  activeColor: AppColors.accent,
                ),
                colors: colors,
              ),
              _buildSettingItem(
                icon: Icons.notifications_outlined,
                title: '消息通知',
                trailing: Switch(
                  value: true,
                  onChanged: (_) {},
                  activeColor: AppColors.accent,
                ),
                colors: colors,
              ),
              _buildSettingItem(
                icon: Icons.favorite_outline,
                title: '我的收藏',
                onTap: () {},
                colors: colors,
              ),
              _buildSettingItem(
                icon: Icons.article_outlined,
                title: AppStrings.myRecommendations,
                onTap: () {},
                colors: colors,
              ),
              _buildSettingItem(
                icon: Icons.help_outline,
                title: '帮助与反馈',
                onTap: () {},
                colors: colors,
              ),
              _buildSettingItem(
                icon: Icons.info_outline,
                title: '关于我们',
                onTap: () {},
                colors: colors,
              ),
              const SizedBox(height: 32),
              
              // 退出登录
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () async {
                    await context.read<AuthProvider>().logout();
                    if (context.mounted) {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (route) => false,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.withOpacity(0.1),
                    foregroundColor: Colors.red,
                  ),
                  child: const Text(AppStrings.logout),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
    required dynamic colors,
  }) {
    return ListTile(
      leading: Icon(icon, color: colors.textSecondary),
      title: Text(title, style: TextStyle(color: colors.textPrimary)),
      trailing: trailing ?? Icon(Icons.chevron_right, color: colors.textMuted),
      onTap: onTap,
    );
  }
}