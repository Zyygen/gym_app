import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/auth_controller.dart';
// Import các controllers khác của bạn...

import 'views/auth/login_view.dart';
import 'views/home_view.dart';
// import 'views/admin/admin_dashboard_view.dart'; // Bỏ comment khi bạn tạo file này

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        // Khởi tạo GymController, LogbookController ở đây...
      ],
      child: const GymApp(),
    ),
  );
}

class GymApp extends StatelessWidget {
  const GymApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gym Manager',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F4F4), // Màu nền sáng cơ bản
      ),
      home: const AppRoot(), // Điểm bắt đầu
    );
  }
}

class AppRoot extends StatelessWidget {
  const AppRoot({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthController>(
      builder: (context, auth, child) {
        // 1. Chưa đăng nhập
        if (!auth.isAuthenticated) {
          return const LoginView();
        }

        // 2. Đã đăng nhập, phân quyền điều hướng
        if (auth.currentUser?.role == UserRole.admin) {
          // Tạm thời trả về Container nếu chưa có AdminDashboardView
          return Scaffold(appBar: AppBar(title: Text('Admin Dashboard')));
          // return const AdminDashboardView();
        }

        // 3. User bình thường
        return const HomeView();
      },
    );
  }
}