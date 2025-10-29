import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../widgets/main_layout.dart';

class WeatherView extends StatefulWidget {
  const WeatherView({super.key});

  @override
  State<WeatherView> createState() => _WeatherViewState();
}

class _WeatherViewState extends State<WeatherView> {
  Map<String, dynamic>? _weatherData;
  bool _isLoading = false;
  String? _error;

  Future<void> _fetchWeather() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    const apiKey = '2277198c6d414b3990a7e6181f3af228';
    const city = 'Santo Domingo';
    const url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city,DO&appid=$apiKey&units=metric&lang=es';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        setState(() {
          _weatherData = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'Error: ${response.reasonPhrase}';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error de conexión';
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: _isLoading
              ? const CircularProgressIndicator()
              : _error != null
                  ? Text(_error!, style: const TextStyle(color: Colors.red))
                  : _weatherData == null
                      ? const Text("Sin datos")
                      : _buildWeatherCard(),
        ),
      ),
    );
  }

  Widget _buildWeatherCard() {
    final cityName = _weatherData!['name'];
    final temp = _weatherData!['main']['temp'];
    final desc = _weatherData!['weather'][0]['description'];
    final icon = _weatherData!['weather'][0]['icon'];
    final humidity = _weatherData!['main']['humidity'];
    final wind = _weatherData!['wind']['speed'];

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Clima en $cityName 🌴',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Image.network(
              'https://openweathermap.org/img/wn/$icon@2x.png',
              width: 100,
            ),
            Text(
              '${temp.toStringAsFixed(1)} °C',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            Text(
              desc.toString().toUpperCase(),
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('💧 Humedad: $humidity%   '),
                Text('💨 Viento: ${wind}m/s'),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Actualizar'),
              onPressed: _fetchWeather,
            ),
          ],
        ),
      ),
    );
  }
}
