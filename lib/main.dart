import 'package:flutter/material.dart';
import 'screens/home_page.dart';
import 'screens/details_page.dart';
import 'screens/checkout_page.dart';
import 'screens/search_page.dart';
import 'screens/favorites_page.dart';
import 'screens/profile_page.dart';
import 'widgets/background_wrapper.dart';

void main() {
  runApp(const QuickServeApp());
}

class QuickServeApp extends StatelessWidget {
  const QuickServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuickServe Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        primaryColor: const Color(0xFFFF6B35),
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.transparent, // Important for background wrapper
        
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 3,
          margin: const EdgeInsets.all(8),
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D3142),
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D3142),
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Color(0xFF4F5D75),
          ),
        ),
        
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF6B35),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
          ),
        ),
      ),
      
      initialRoute: '/',
      routes: {
        '/': (context) => const BackgroundWrapper(child: HomePage()),
        '/details': (context) => const BackgroundWrapper(child: DetailsPage()),
        '/checkout': (context) => const BackgroundWrapper(child: CheckoutPage()),
        '/search': (context) => const BackgroundWrapper(child: SearchPage()),
        '/favorites': (context) => const BackgroundWrapper(child: FavoritesPage()),
        '/profile': (context) => const BackgroundWrapper(child: ProfilePage()),
      },
    );
  }
}