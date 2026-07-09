import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

// صفحات التطبيق
import 'home.dart';
import 'login.dart';
import 'signup.dart';
import 'one.dart';       // صفحة MPage
import 'splash.dart';
import 'add.dart';       // صفحة Add Product
import 'cart.dart';      // صفحة Cart
import 'profile.dart';   // صفحة Profile

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // تهيئة Firebase
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Final Project',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: Colors.blueAccent,
      ),
      initialRoute: '/', // البداية تكون صفحة Splash
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/cars': (context) => const MPage(),
        '/add-product': (context) => const AddProductPage(),
        '/cart': (context) => const CartPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}
