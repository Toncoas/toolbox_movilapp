import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../widgets/main_layout.dart';

class AgeView extends StatefulWidget {
  const AgeView({super.key});

  @override
  State<AgeView> createState() => _AgeViewState();
}

class _AgeViewState extends State<AgeView> {
  final TextEditingController _controller = TextEditingController();
  int? _age;
  String? _category;
  bool _isLoading = false;

  Future<void> _fetchAge(String name) async {
    setState(() {
      _isLoading = true;
      _age = null;
      _category = null;
    });

    final url = Uri.parse('https://api.agify.io/?name=$name');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final age = data['age'];

      String category;
      if (age == null) {
        category = "No disponible";
      } else if (age < 18) {
        category = "Joven";
      } else if (age < 60) {
        category = "Adulto";
      } else {
        category = "Anciano";
      }

      setState(() {
        _age = age;
        _category = category;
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
    String imageUrl;

    if (_category == "Joven") {
      bgColor = Colors.green.shade100;
      imageUrl = 'https://cdn-icons-png.flaticon.com/512/4151/4151022.png';
    } else if (_category == "Adulto") {
      bgColor = Colors.orange.shade100;
      imageUrl = 'https://cdn-icons-png.flaticon.com/512/4151/4151023.png';
    } else if (_category == "Anciano") {
      bgColor = Colors.grey.shade300;
      imageUrl = 'https://cdn-icons-png.flaticon.com/512/4151/4151015.png';
    } else {
      bgColor = Colors.white;
      imageUrl = '';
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
                  'Calcular Edad y Etapa de Vida',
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
                      _fetchAge(_controller.text.trim());
                    }
                  },
                  child: const Text('Consultar'),
                ),

                const SizedBox(height: 30),

                if (_isLoading)
                  const CircularProgressIndicator(),

                if (!_isLoading && _age != null) ...[
                  Text(
                    'Edad estimada: $_age años',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Categoría: $_category',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  if (imageUrl.isNotEmpty)
                    Image.network(imageUrl, width: 100),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
