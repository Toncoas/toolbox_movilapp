import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../widgets/main_layout.dart';
import 'package:url_launcher/url_launcher.dart';

class UniversitiesView extends StatefulWidget {
  const UniversitiesView({super.key});

  @override
  State<UniversitiesView> createState() => _UniversitiesViewState();
}

class _UniversitiesViewState extends State<UniversitiesView> {
  final TextEditingController _controller = TextEditingController();
  List<dynamic> _universities = [];
  bool _isLoading = false;

  Future<void> _fetchUniversities(String country) async {
    setState(() {
      _isLoading = true;
      _universities = [];
    });

    final url = Uri.parse(
        'http://universities.hipolabs.com/search?country=${Uri.encodeComponent(country)}');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _universities = data;
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _openWebsite(String url) async {
    if (!url.startsWith('http')) {
      url = 'http://$url';
    }
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Buscar Universidades por País',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Nombre del país (en inglés)',
                hintText: 'Ejemplo: Dominican Republic',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  _fetchUniversities(_controller.text.trim());
                }
              },
              child: const Text('Buscar'),
            ),
            const SizedBox(height: 20),
            if (_isLoading) const CircularProgressIndicator(),
            if (!_isLoading && _universities.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: _universities.length,
                  itemBuilder: (context, index) {
                    final uni = _universities[index];
                    final name = uni['name'];
                    final domain = (uni['domains'] != null &&
                            uni['domains'].isNotEmpty)
                        ? uni['domains'][0]
                        : 'No disponible';
                    final webPage = (uni['web_pages'] != null &&
                            uni['web_pages'].isNotEmpty)
                        ? uni['web_pages'][0]
                        : '';

                    return Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(name,
                            style:
                                const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(domain),
                        trailing: IconButton(
                          icon: const Icon(Icons.link),
                          onPressed: webPage.isNotEmpty
                              ? () => _openWebsite(webPage)
                              : null,
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
