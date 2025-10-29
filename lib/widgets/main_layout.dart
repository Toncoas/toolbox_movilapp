import 'package:flutter/material.dart';

class MainLayout extends StatelessWidget {
  final Widget child; // Contenido dinámico de cada vista

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caja de Herramientas"),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blueAccent),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.build, color: Colors.white, size: 50),
                  SizedBox(height: 10),
                  Text(
                    'Caja de Herramientas',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),
            _drawerItem(context, Icons.home, "Inicio", '/'),
            _drawerItem(context, Icons.person, "Predicción de Género", '/gender'),
            _drawerItem(context, Icons.cake, "Edad y Etapa", '/age'),
            _drawerItem(context, Icons.school, "Universidades", '/universities'),
            _drawerItem(context, Icons.cloud, "Clima RD", '/weather'),
            _drawerItem(context, Icons.catching_pokemon, "Pokémon", '/pokemon'),
            _drawerItem(context, Icons.article, "Noticias", '/news'),
            const Divider(),
            _drawerItem(context, Icons.info, "Acerca de mí", '/about'),
          ],
        ),
      ),
      body: SafeArea(child: child),
    );
  }

  // Método auxiliar para crear los ítems del Drawer
  ListTile _drawerItem(BuildContext context, IconData icon, String title, String route) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        // Cierra el Drawer antes de navegar
        Navigator.pop(context);
        // Evita duplicar la navegación si ya estás en la ruta
        if (ModalRoute.of(context)?.settings.name != route) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
    );
  }
}
