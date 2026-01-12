import 'package:flutter/material.dart';
// 1. Import your weather screen (ensure the path matches your project structure)
import 'screens/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false, // Optional: removes the debug banner
      theme: ThemeData(
        // Fix: Added 'ColorScheme' before .fromSeed
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // 2. Set WeatherScreen as the home page
      home: const WeatherScreen(),
    );
  }
}
