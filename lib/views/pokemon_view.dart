import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:audioplayers/audioplayers.dart';
import '../widgets/main_layout.dart';

class PokemonView extends StatefulWidget {
  const PokemonView({super.key});

  @override
  State<PokemonView> createState() => _PokemonViewState();
}

class _PokemonViewState extends State<PokemonView> {
  final TextEditingController _controller = TextEditingController();
  Map<String, dynamic>? _pokemon;
  bool _isLoading = false;
  String? _error;
  final AudioPlayer _audioPlayer = AudioPlayer();

  Future<void> _fetchPokemon(String name) async {
    setState(() {
      _isLoading = true;
      _error = null;
      _pokemon = null;
    });

    final url = Uri.parse('https://pokeapi.co/api/v2/pokemon/${name.toLowerCase()}');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        setState(() {
          _pokemon = json.decode(response.body);
          _isLoading = false;
        });
      } else {
        setState(() {
          _error = 'Pokémon no encontrado.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error de conexión.';
        _isLoading = false;
      });
    }
  }

  Future<void> _playCry() async {
    if (_pokemon == null) return;
    final id = _pokemon!['id'];
    final url = Uri.parse('https://raw.githubusercontent.com/PokeAPI/cries/main/cries/pokemon/latest/$id.ogg');
    await _audioPlayer.play(UrlSource(url.toString()));
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Buscar Pokémon',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Nombre del Pokémon',
                hintText: 'Ejemplo: pikachu',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  _fetchPokemon(_controller.text.trim());
                }
              },
              child: const Text('Buscar'),
            ),
            const SizedBox(height: 20),
            if (_isLoading)
              const CircularProgressIndicator(),
            if (_error != null)
              Text(_error!, style: const TextStyle(color: Colors.red)),
            if (!_isLoading && _pokemon != null) _buildPokemonCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildPokemonCard() {
    final name = _pokemon!['name'];
    final exp = _pokemon!['base_experience'];
    final imgUrl = _pokemon!['sprites']['other']['official-artwork']['front_default'];
    final abilities = (_pokemon!['abilities'] as List)
        .map((a) => a['ability']['name'])
        .toList();

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              name.toString().toUpperCase(),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Image.network(imgUrl, width: 150, height: 150),
            const SizedBox(height: 10),
            Text('Experiencia base: $exp'),
            const SizedBox(height: 10),
            Text('Habilidades:',
                style: const TextStyle(fontWeight: FontWeight.bold)),
            ...abilities.map((a) => Text('• $a')),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _playCry,
              icon: const Icon(Icons.volume_up),
              label: const Text('Reproducir sonido'),
            ),
          ],
        ),
      ),
    );
  }
}
