import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/target_screen.dart';
import 'screens/doa_screen.dart';
import 'screens/doa_detail_screen.dart';
import 'screens/profile_screen.dart';  // Import ProfileScreen

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Penyemangat Pagi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/register': (context) => RegisterScreen(),
        '/home': (context) => HomeScreen(),
        '/target': (context) => TargetScreen(),
        '/doa': (context) => DoaScreen(),
        '/doaDetail': (context) => DoaDetailScreen(doa: {}),
        '/profile': (context) => ProfileScreen(),  // Tambahkan rute untuk ProfileScreen
      },
    );
  }
}
