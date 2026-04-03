import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _user != null;

  AuthProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    await StorageService.init();
    _user = StorageService.getUser();
    notifyListeners();
  }

  Future<bool> login(String phone, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await AuthService.login(phone, password);
    
    _isLoading = false;
    
    if (result['success']) {
      _user = result['user'] as User;
      await StorageService.saveUser(_user!);
      notifyListeners();
      return true;
    }
    
    notifyListeners();
    return false;
  }

  Future<bool> register(String phone, String password) async {
    _isLoading = true;
    notifyListeners();

    final result = await AuthService.register(phone, password);
    
    _isLoading = false;
    
    if (result['success']) {
      _user = result['user'] as User;
      await StorageService.saveUser(_user!);
      notifyListeners();
      return true;
    }
    
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    await AuthService.logout();
    await StorageService.clearUser();
    _user = null;
    notifyListeners();
  }

  void setGuestMode() {
    _user = User(
      id: 'guest',
      phone: 'guest',
      name: '游客',
    );
    notifyListeners();
  }
}