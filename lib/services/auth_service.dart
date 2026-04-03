import 'dart:convert';
import '../models/user.dart';

class AuthService {
  // 模拟用户数据库
  static final List<User> _users = [];
  static User? _currentUser;

  // 注册
  static Future<Map<String, dynamic>> register(String phone, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final existingUser = _users.any((u) => u.phone == phone);
    if (existingUser) {
      return {'success': false, 'error': '手机号已注册'};
    }
    
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      phone: phone,
      name: '用户${phone.substring(phone.length - 4)}',
    );
    
    _users.add(newUser);
    _currentUser = newUser;
    
    return {'success': true, 'user': newUser};
  }

  // 登录
  static Future<Map<String, dynamic>> login(String phone, String password) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    // 检查是否已注册
    final user = _users.firstWhere(
      (u) => u.phone == phone,
      orElse: () => User(id: '', phone: '', name: ''),
    );
    
    if (user.id.isEmpty) {
      return {'success': false, 'error': '手机号或密码错误'};
    }
    
    _currentUser = user;
    return {'success': true, 'user': user};
  }

  // 重置密码
  static Future<Map<String, dynamic>> resetPassword(String phone, String newPassword) async {
    await Future.delayed(const Duration(milliseconds: 500));
    
    final userIndex = _users.indexWhere((u) => u.phone == phone);
    if (userIndex == -1) {
      return {'success': false, 'error': '手机号未注册'};
    }
    
    return {'success': true};
  }

  // 获取当前用户
  static User? get currentUser => _currentUser;

  // 登出
  static Future<void> logout() async {
    _currentUser = null;
  }

  // 发送验证码（模拟）
  static Future<Map<String, dynamic>> sendVerifyCode(String phone) async {
    await Future.delayed(const Duration(seconds: 1));
    return {'success': true, 'code': '123456'};
  }

  // 检查是否登录
  static bool get isLoggedIn => _currentUser != null;
}