import 'package:flutter/material.dart';
import 'package:weather_app/screens/weather_screen.dart'; // This is the correct import

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(
        // FIXED: Added 'ColorScheme' before .fromSeed
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // CHANGED: Removed MyHomePage and replaced it with WeatherScreen
      home: const WeatherScreen(),
    );
  }
}
