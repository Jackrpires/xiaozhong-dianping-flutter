# 小众点评 Flutter 版

从 React Native 迁移到 Flutter 的完整项目。

## 功能特性

- ✅ 完整的登录/注册/忘记密码系统
- ✅ 10个演示店铺数据
- ✅ 卡片堆叠浏览界面
- ✅ 店铺详情页
- ✅ 发布推荐功能
- ✅ 个人中心（深色模式切换）
- ✅ 游客模式

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── app.dart                  # 应用配置
├── models/                   # 数据模型
│   ├── user.dart
│   ├── shop.dart
│   └── recommendation.dart   # 包含10个演示数据
├── services/                 # 服务层
│   ├── auth_service.dart
│   └── storage_service.dart
├── providers/                # 状态管理
│   ├── auth_provider.dart
│   └── theme_provider.dart
├── screens/                  # 页面
│   ├── login_screen.dart
│   ├── register_screen.dart
│   ├── forgot_password_screen.dart
│   ├── home_screen.dart      # 首页卡片浏览
│   ├── shop_detail_screen.dart
│   ├── create_post_screen.dart
│   └── profile_screen.dart
├── widgets/                  # 组件
│   └── tag_chip.dart
└── utils/                    # 工具
    └── constants.dart
```

## 运行步骤

1. **安装 Flutter SDK**
   ```bash
   # 确保已安装 Flutter
   flutter doctor
   ```

2. **安装依赖**
   ```bash
   cd xiaozhong-dianping-flutter
   flutter pub get
   ```

3. **运行应用**
   ```bash
   # 开发模式运行
   flutter run
   
   # 或指定设备
   flutter run -d ios
   flutter run -d android
   ```

4. **构建发布版本**
   ```bash
   # Android
   flutter build apk --release
   flutter build appbundle --release
   
   # iOS
   flutter build ios --release
   ```

## 演示数据

包含10个精选店铺推荐：
1. Hidden Brew Lab - 精品咖啡
2. 月夜面包房 - 深夜烘焙
3. 半日闲书店 - 老洋房书店
4. 琥珀酒场 - 清酒专门店
5. 时光杂货铺 - vintage杂货
6. 麺屋一燈 - 限量拉面
7. 森呼吸花房 - 植物工作室
8. 旋转唱片行 - 黑胶唱片
9. 听雨茶寮 - 临河茶馆
10. 慢时光工坊 - 手作工作室

## 登录信息

- 验证码（演示用）：123456
- 支持游客模式直接浏览

## 技术栈

- Flutter 3.x
- Dart
- Provider 状态管理
- SharedPreferences 本地存储

## 与 RN 版本对比

| 特性 | Flutter | React Native |
|------|---------|--------------|
| 性能 | 接近原生 | 需优化 |
| 包体积 | 较小 | 较大 |
| 上架审核 | 更顺畅 | 偶有桥接问题 |
| 热更新 | 国内受限 | 可用 |
| 开发体验 | 热重载快 | Metro 较慢 |

## License

MIT