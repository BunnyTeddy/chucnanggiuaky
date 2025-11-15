import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider with ChangeNotifier {
  // Mock credentials
  static const String _mockEmail = 'user@gmail.com';
  static const String _mockPassword = 'user';
  
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;

  // Đăng nhập (Mock)
  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      // Check mock credentials (trim and lowercase for flexibility)
      final cleanEmail = email.trim().toLowerCase();
      final cleanPassword = password.trim();
      
      if (cleanEmail == _mockEmail.toLowerCase() && cleanPassword == _mockPassword) {
        _currentUser = UserModel(
          id: 'mock_user_123',
          email: _mockEmail,
          name: 'Mock User',
          createdAt: DateTime.now(),
        );
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = 'Email hoặc mật khẩu không đúng!';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Đăng ký (Mock - chấp nhận mọi thông tin)
  Future<bool> signUp(String email, String password, String name) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      // Mock: tự động tạo user
      _currentUser = UserModel(
        id: 'mock_user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        name: name,
        createdAt: DateTime.now(),
      );
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Đăng xuất
  Future<void> signOut() async {
    _currentUser = null;
    notifyListeners();
  }

  // Tải user hiện tại (Mock - luôn null khi mới khởi động)
  Future<void> loadCurrentUser() async {
    // Mock: không có persistent login
    _currentUser = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
