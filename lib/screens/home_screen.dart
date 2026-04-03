import 'dart:math' show pi;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recommendation.dart';
import '../providers/auth_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/constants.dart';
import 'create_post_screen.dart';
import 'profile_screen.dart';
import 'shop_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Recommendation> _recommendations = Recommendation.mockRecommendations;
  int _currentIndex = 0;

  void _onSwipe(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = isDark ? AppColors.dark : AppColors.light;
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      backgroundColor: colors.bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(colors, user),
            Expanded(
              child: _recommendations.isEmpty
                  ? _buildEmptyState(colors)
                  : _buildCardStack(colors),
            ),
            _buildBottomControls(colors),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(dynamic colors, dynamic user) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppStrings.appName,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: colors.textPrimary,
            ),
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.add_circle_outline),
                color: colors.textPrimary,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CreatePostScreen()),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.person_outline),
                color: colors.textPrimary,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(dynamic colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.storefront_outlined,
            size: 64,
            color: colors.textMuted,
          ),
          const SizedBox(height: 16),
          Text(
            '暂无推荐',
            style: TextStyle(
              fontSize: 18,
              color: colors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '成为第一个推荐者吧！',
            style: TextStyle(
              fontSize: 14,
              color: colors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardStack(dynamic colors) {
    return GestureDetector(
      onTap: () {
        if (_currentIndex < _recommendations.length) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ShopDetailScreen(
                recommendation: _recommendations[_currentIndex],
              ),
            ),
          );
        }
      },
      child: Stack(
        children: [
          // 背景卡片
          if (_currentIndex + 1 < _recommendations.length)
            _buildBackgroundCard(colors, _recommendations[_currentIndex + 1]),
          
          // 当前卡片
          if (_currentIndex < _recommendations.length)
            _buildCurrentCard(colors, _recommendations[_currentIndex]),
          
          // 指示器
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${_currentIndex + 1} / ${_recommendations.length}',
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackgroundCard(dynamic colors, Recommendation rec) {
    return Positioned.fill(
      child: Container(
        margin: const EdgeInsets.fromLTRB(30, 60, 30, 80),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
          child: Opacity(
            opacity: 0.5,
            child: rec.images.isNotEmpty
                ? Image.network(
                    rec.images[0],
                    fit: BoxFit.cover,
                  )
                : Container(color: colors.surface),
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentCard(dynamic colors, Recommendation rec) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 40, 20, 60),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLarge),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 图片
            Expanded(
              flex: 3,
              child: rec.images.isNotEmpty
                  ? Image.network(
                      rec.images[0],
                      fit: BoxFit.cover,
                      width: double.infinity,
                    )
                  : Container(color: colors.surface),
            ),
            
            // 内容
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.paddingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 店铺名和分类
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            rec.shop.name,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: colors.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            rec.shop.category,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    
                    // 地址
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: colors.textMuted,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            rec.shop.address,
                            style: TextStyle(
                              fontSize: 14,
                              color: colors.textSecondary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    
                    // 推荐理由
                    Text(
                      rec.reason,
                      style: TextStyle(
                        fontSize: 14,
                        color: colors.textSecondary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    
                    // 标签
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: rec.shop.tags.map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colors.surface,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.textSecondary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls(dynamic colors) {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.paddingMedium),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildControlButton(
            icon: Icons.close,
            color: Colors.red,
            onTap: () {
              if (_currentIndex < _recommendations.length - 1) {
                setState(() {
                  _currentIndex++;
                });
              }
            },
          ),
          _buildControlButton(
            icon: Icons.favorite,
            color: AppColors.accent,
            onTap: () {
              if (_currentIndex < _recommendations.length - 1) {
                setState(() {
                  _currentIndex++;
                });
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: color,
          size: 30,
        ),
      ),
    );
  }
}