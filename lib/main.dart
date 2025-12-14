import 'package:flutter/material.dart';
import 'package:flutter_application_3/model/product.dart';

// Import các màn hình dự án cũ
import 'screens/my_home_page.dart';
import 'screens/my_place.dart';
import 'screens/home.dart';
import 'screens/my_product.dart';
import 'screens/product_detail_screen.dart';

// Import các màn hình dự án mới
import 'screens/course_list_screen.dart';
import 'screens/counter_screen.dart';
import 'screens/bmi_calculator_screen.dart';
import 'screens/feedback_form_screen.dart';
import 'screens/login_form_screen.dart';
import 'screens/register_form_screen.dart';
import 'screens/login_api_screen.dart';
import 'screens/home_screen.dart';

// 🔹 DỰ ÁN MỚI
import 'screens/ColorChanging.dart';
import 'screens/CountdownTime.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio - Phan Xuân Quý',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/project1': (context) => const MyHomePage(),
        '/project2': (context) => const MyPlace(),
        '/project3': (context) => const Home(),
        '/project4': (context) => const MyProduct(),
        '/project5': (context) => const CourseListScreen(),
        '/project6': (context) => const CounterScreen(),
        '/project7': (context) => const BMICalculatorScreen(),
        '/project8': (context) => const FeedbackFormScreen(),
        '/project9': (context) => const LoginFormScreen(),
        '/project10': (context) => const RegisterFormScreen(),
        '/project11': (context) => const LoginAPIScreen(),
        '/project12': (context) => const ColorChangingScreen(),
        '/project13': (context) => const CountdownTime(),

        '/detail': (context) {
          final product =
              ModalRoute.of(context)!.settings.arguments as Product;
          return ProductDetailScreen(product: product);
        },
      },
    );
  }
}

// ==================== TRANG CHỦ ====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Phan Xuân Quý',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blue,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue, Colors.lightBlueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/anhchandung.jpg',
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Phan Xuân Quý',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Các dự án Flutter',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            _buildMenuItem(context,
                icon: Icons.home, title: 'Trang chủ', route: '/'),

            const Divider(),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'DỰ ÁN',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey),
              ),
            ),

            _buildMenuItem(context,
                icon: Icons.code,
                title: 'Bài 1: Hello World',
                route: '/project1'),
            _buildMenuItem(context,
                icon: Icons.place,
                title: 'Bài 2: Place Layout',
                route: '/project2'),
            _buildMenuItem(context,
                icon: Icons.grid_view,
                title: 'Bài 3: Search & Grid',
                route: '/project3'),
            _buildMenuItem(context,
                icon: Icons.shopping_bag,
                title: 'Bài 4: Product API',
                route: '/project4'),
            _buildMenuItem(context,
                icon: Icons.school,
                title: 'Bài 5: Course List',
                route: '/project5'),
            _buildMenuItem(context,
                icon: Icons.add_circle,
                title: 'Bài 6: Counter App',
                route: '/project6'),
            _buildMenuItem(context,
                icon: Icons.monitor_weight,
                title: 'Bài 7: BMI Calculator',
                route: '/project7'),
            _buildMenuItem(context,
                icon: Icons.feedback,
                title: 'Bài 8: Feedback Form',
                route: '/project8'),
            _buildMenuItem(context,
                icon: Icons.login,
                title: 'Bài 9: Login Form',
                route: '/project9'),
            _buildMenuItem(context,
                icon: Icons.person_add,
                title: 'Bài 10: Register Form',
                route: '/project10'),
            _buildMenuItem(context,
                icon: Icons.api,
                title: 'Bài 11: Login with API',
                route: '/project11'),
            _buildMenuItem(context,
                icon: Icons.color_lens,
                title: 'Bài 12: Color Changing',
                route: '/project12'),
            _buildMenuItem(context,
                icon: Icons.timer,
                title: 'Bài 13: Countdown Timer',
                route: '/project13'),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView( // Thêm Scroll để tránh tràn trên màn nhỏ
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ===== ẢNH ĐẠI DIỆN SIÊU LỚN (400x400) =====
                  Container(
                    padding: const EdgeInsets.all(16), // Viền trắng dày hơn
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.5),
                          blurRadius: 40,
                          spreadRadius: 10,
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/anhchandung.jpg',
                        width: 400,   // Gấp đôi lần trước: 200 → 400
                        height: 400,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 80), // Khoảng cách lớn hơn để cân đối

                  const Text(
                    'Chào mừng đến với',
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Portfolio Flutter',
                    style: TextStyle(
                      fontSize: 64, // Tăng thêm để cân xứng với ảnh lớn
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                      letterSpacing: 1.5,
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'của Phan Xuân Quý',
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 100),

                  // ===== PHẦN THỐNG KÊ =====
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 40),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatItem('13', 'Dự án'),
                        Container(height: 70, width: 2, color: Colors.grey[300]),
                        _buildStatItem('Flutter', 'Công nghệ'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(fontSize: 22, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildMenuItem(BuildContext context,
      {required IconData icon,
      required String title,
      required String route}) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        Navigator.pop(context);
        if (route != '/') Navigator.pushNamed(context, route);
      },
    );
  }
}