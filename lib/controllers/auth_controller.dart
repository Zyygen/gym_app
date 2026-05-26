import 'package:flutter/material.dart';
import '../models/user_profile.dart';

class AuthController extends ChangeNotifier {
  UserProfile? _currentUser;
  bool _isLoading = false;

  UserProfile? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  // Hàm Đăng nhập giả lập
  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    // Giả lập thời gian chờ gọi API
    await Future.delayed(const Duration(seconds: 2));

    // Logic kiểm tra tài khoản
    if (email == 'admin@gym.com') {
      _currentUser = UserProfile(
        uid: 'admin_01',
        fullName: 'Admin System',
        phoneNumber: '0999999999',
        role: UserRole.admin,
        // Các trường khác tuỳ bạn set
      );
    } else {
      _currentUser = UserProfile(
        uid: 'user_01',
        fullName: 'Người Tập Gym',
        phoneNumber: '0912345678',
        role: UserRole.user,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  // Hàm Đăng xuất
  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}