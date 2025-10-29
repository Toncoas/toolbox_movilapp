import 'package:flutter/material.dart';
import '../widgets/main_layout.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/perfil.jpg',
              width: 180,
            ),
            const SizedBox(height: 20),
            const Text(
              "Bienvenido a la Caja de Herramientas",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Usa el menú lateral para explorar las funciones disponibles.",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
