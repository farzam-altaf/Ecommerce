import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:new_app/login_screen.dart';
import 'package:new_app/screens/updateprofile.dart';
import 'package:new_app/signup_screen.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'signup.dart';
import 'signin.dart';
import 'home.dart';
import 'auth_service.dart';
import 'services/theme_service.dart';

// Import your e-commerce screens
import 'screens/products.dart';
import 'screens/product_detail.dart';
import 'screens/cart.dart';
import 'screens/checkout.dart';
import 'screens/profile.dart';
import 'screens/admin_dashboard.dart';
import 'package:flutter/rendering.dart';

class RouteDeterminer extends StatefulWidget {
  const RouteDeterminer({super.key});

  @override
  _RouteDeterminerState createState() => _RouteDeterminerState();
}

class _RouteDeterminerState extends State<RouteDeterminer> {
  @override
  void initState() {
    super.initState();
    _determineRoute();
  }

  Future<void> _determineRoute() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await AuthService.updateUserFromFirebase(user);
      if (AuthService.isAdmin) {
        Navigator.pushReplacementNamed(context, '/admin');
      } else {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } else {
      Navigator.pushReplacementNamed(context, '/signin');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

void main() async {
  debugPaintSizeEnabled = false;
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyAzGyYa5Fd_BEGxFjJ8-980TzcJvr14LPQ",
      authDomain: "test-project-5448d.firebaseapp.com",
      projectId: "test-project-5448d",
      storageBucket: "test-project-5448d.firebasestorage.app",
      messagingSenderId: "1090742822853",
      appId: "1:1090742822853:web:b9af9e979f6f95e9048dac",
      measurementId: "G-3BXJVL5B7K",
    ),
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeService>(
      builder: (context, themeService, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Auth & E-Commerce',
          theme: themeService.currentTheme,
          // Auth-based initial route
          initialRoute: '/route_determiner',
          routes: {
            '/route_determiner': (context) => const RouteDeterminer(),
            // Auth routes
            '/signup': (context) => const SignupPage(),
            '/signin': (context) => const SigninPage(),
            '/home': (context) => const HomePage(),

            // E-commerce routes
            '/product': (context) => const ProductListingPage(),
            '/productdetail': (context) => const ProductDetailPage(),
            '/cart': (context) => const CartPage(),
            '/checkout': (context) => const CheckoutPage(), 
            '/profile': (context) => const ProfilePage(),
            '/updateprofile': (context) => const UpdateProfilePage(),
            '/admin': (context) => const AdminDashboard(),
          },
        );
      },
    );
  }
}
