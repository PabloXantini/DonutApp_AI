import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'providers/cart_provider.dart';

void main() {
  runApp(
    const CartStateWidget(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Donut App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFDF7f3), // Match the background color in screenshot
      ),
      home: const HomePage(),
    );
  }
}
