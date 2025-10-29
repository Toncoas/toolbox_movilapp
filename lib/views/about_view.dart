import 'package:flutter/material.dart';
import '../widgets/main_layout.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  void _launchUrl(String url) async {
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
              'Acerca de mí',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ClipOval(
              child: Image.asset(
                'assets/images/perfil.jpg',
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Angel Luis',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Desarrollador de aplicaciones móviles y entusiasta de Flutter. Apasionado por crear soluciones funcionales y visualmente atractivas.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.email),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _launchUrl('angelluisdelasnuecesramirez@gmail.com'),
                      child: const Text(
                        'angelluisdelasnuecesramirez@gmail.com',
                        style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.phone),
                    const SizedBox(width: 10),
                    const Text('809 861 1349'),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.link),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _launchUrl('https://github.com/Toncoas'),
                      child: const Text(
                        'GitHub',
                        style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.business),
                    const SizedBox(width: 10),
                    GestureDetector(
                      onTap: () => _launchUrl('https://www.linkedin.com/in/angel-luis-undefined-95254135a/'),
                      child: const Text(
                        'LinkedIn',
                        style: TextStyle(
                            color: Colors.blue,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
