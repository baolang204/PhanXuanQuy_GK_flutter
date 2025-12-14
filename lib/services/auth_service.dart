import 'dart:convert';
import 'package:http/http.dart' as http;

// Class chứa thông tin User
class User {
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;
  final int age;
  final String birthDate;
  final String address;

  User({
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
    required this.age,
    required this.birthDate,
    required this.address,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      username: json['username'],
      email: json['email'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      gender: json['gender'],
      image: json['image'],
      age: json['age'],
      birthDate: json['birthDate'],
      address:
          '${json['address']['address']}, ${json['address']['city']}, ${json['address']['state']}',
    );
  }

  String get fullName => '$firstName $lastName';
}

// Class quản lý authentication
class AuthService {
  static const String _baseUrl = 'https://dummyjson.com';

  // Hàm đăng nhập
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'token': data['accessToken'],
          'message': 'Đăng nhập thành công',
        };
      } else {
        return {
          'success': false,
          'message': 'Sai tên đăng nhập hoặc mật khẩu',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Lỗi kết nối. Vui lòng thử lại',
      };
    }
  }

  // Hàm lấy thông tin user
  Future<User?> getUserInfo(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/auth/me'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return User.fromJson(data);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}