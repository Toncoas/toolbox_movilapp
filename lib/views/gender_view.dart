import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../widgets/main_layout.dart';

class GenderView extends StatefulWidget {
  const GenderView({super.key});

  @override
  State<GenderView> createState() => _GenderViewState();
}

class _GenderViewState extends State<GenderView> {
  final TextEditingController _controller = TextEditingController();
  String? _gender;
  double? _probability;
  bool _isLoading = false;

  Future<void> _fetchGender(String name) async {
    setState(() {
      _isLoading = true;
      _gender = null;
      _probability = null;
    });

    final url = Uri.parse('https://api.genderize.io/?name=$name');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _gender = data['gender'];
        _probability = (data['probability'] ?? 0.0) * 100;
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor;

    if (_gender == 'male') {
      bgColor = Colors.blue.shade100;
    } else if (_gender == 'female') {
      bgColor = Colors.pink.shade100;
    } else {
      bgColor = Colors.grey.shade200;
    }

    return MainLayout(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: bgColor,
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Predicción de Género',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    labelText: 'Ingresa un nombre',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    if (_controller.text.isNotEmpty) {
                      _fetchGender(_controller.text.trim());
                    }
                  },
                  child: const Text('Predecir'),
                ),
                const SizedBox(height: 30),

                if (_isLoading)
                  const CircularProgressIndicator(),

                if (!_isLoading && _gender != null) ...[
                  Text(
                    'Género: ${_gender == 'male' ? 'Masculino' : 'Femenino'}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Probabilidad: ${_probability?.toStringAsFixed(1)}%',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  Image.network(
                    _gender == 'male'
                        ? 'https://cdn-icons-png.flaticon.com/512/1077/1077012.png'
                        : 'https://cdn-icons-png.flaticon.com/512/1077/1077011.png',
                    width: 100,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
