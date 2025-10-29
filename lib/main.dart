import 'package:flutter/material.dart';
import 'views/home_view.dart';
import 'widgets/main_layout.dart';
import 'views/gender_view.dart';
import 'views/age_view.dart';
import 'views/universities_view.dart';
import 'views/weather_view.dart';
import 'views/pokemon_view.dart';
import 'views/news_view.dart';
import 'views/about_view.dart';

void main() {
  runApp(const ToolboxApp());
}

class ToolboxApp extends StatelessWidget {
  const ToolboxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Toolbox App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeView(),
        '/gender': (context) => const GenderView(),
        '/age': (context) => const AgeView(),
        '/universities': (context) => const UniversitiesView(),
        '/weather': (context) => const WeatherView(),
        '/pokemon': (context) => const PokemonView(),
        '/news': (context) => const NewsView(),
        '/about': (context) => const AboutView(),

      },
    );
  }
}

// Vista temporal
class PlaceholderView extends StatelessWidget {
  final String title;
  const PlaceholderView({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Center(
        child: Text('Aquí irá la vista de $title'),
      ),
    );
  }
}
