import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_application_3/services/auth_service.dart';
import 'package:flutter_application_3/screens/login_api_screen.dart';

class HomeScreen extends StatefulWidget {
  final String token;

  const HomeScreen({super.key, required this.token});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();
  User? _user;
  bool _isLoading = true;
  Timer? _logoutTimer;

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
    _startLogoutTimer();
  }

  Future<void> _loadUserInfo() async {
    final user = await _authService.getUserInfo(widget.token);

    if (mounted) {
      setState(() {
        _user = user;
        _isLoading = false;
      });

      if (user == null) {
        _logout();
      }
    }
  }

  void _startLogoutTimer() {
    _logoutTimer = Timer(const Duration(minutes: 30), () {
      if (mounted) {
        _showTokenExpiredDialog();
      }
    });
  }

  void _showTokenExpiredDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Phiên đăng nhập hết hạn'),
        content: const Text(
            'Phiên đăng nhập của bạn đã hết hạn. Vui lòng đăng nhập lại.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _logout();
            },
            child: const Text('Đồng ý'),
          ),
        ],
      ),
    );
  }

  void _logout() {
    _logoutTimer?.cancel();

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginAPIScreen()),
        (route) => false,
      );
    }
  }

  @override
  void dispose() {
    _logoutTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Thông tin người dùng',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Đăng xuất',
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Xác nhận đăng xuất'),
                  content: const Text('Bạn có chắc chắn muốn đăng xuất?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Hủy'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _logout();
                      },
                      child: const Text('Đăng xuất'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _user == null
              ? const Center(child: Text('Không thể tải thông tin người dùng'))
              : _buildUserInfo(),
    );
  }

  Widget _buildUserInfo() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: NetworkImage(_user!.image),
            backgroundColor: Colors.grey.shade200,
          ),
          const SizedBox(height: 20),
          Text(
            _user!.fullName,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '@${_user!.username}',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 30),
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildInfoRow(Icons.email, 'Email', _user!.email),
                  const Divider(height: 30),
                  _buildInfoRow(Icons.cake, 'Tuổi', '${_user!.age} tuổi'),
                  const Divider(height: 30),
                  _buildInfoRow(Icons.person, 'Giới tính',
                      _user!.gender == 'male' ? 'Nam' : 'Nữ'),
                  const Divider(height: 30),
                  _buildInfoRow(
                      Icons.calendar_today, 'Ngày sinh', _user!.birthDate),
                  const Divider(height: 30),
                  _buildInfoRow(Icons.location_on, 'Địa chỉ', _user!.address),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: Colors.orange.shade700),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Phiên đăng nhập sẽ tự động hết hạn sau 30 phút',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.orange.shade900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue, size: 24),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}