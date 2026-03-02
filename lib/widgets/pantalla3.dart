import 'package:flutter/material.dart';

class Pantalla3 extends StatelessWidget {
  const Pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    // Color distintivo: Verde Esmeralda
    final Color colorTema = const Color(0xFF00695C); 

    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1), // Fondo verdoso muy claro
      body: Column(
        children: [
          // --- HEADER ---
          Container(
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 25),
            color: colorTema,
            child: const Center(
              child: Text(
                "¡TODO LISTO!", // Texto cambiado
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w300),
              ),
            ),
          ),

          // --- IMAGEN CENTRAL ---
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  'https://raw.githubusercontent.com/LiraRodriguezMaximiliano/imagenes-para-flutter-6I-11-02-26/refs/heads/main/i2.PNG',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    Icon(Icons.wb_sunny_outlined, size: 100, color: colorTema),
                ),
              ),
            ),
          ),

          // --- SECCIÓN DE CALIFICACIÓN ---
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: colorTema,
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(40)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "¿CÓMO FUE TU EXPERIENCIA?", // Texto cambiado
                    style: TextStyle(color: Colors.white, fontSize: 18, letterSpacing: 1),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 35),
                      Icon(Icons.star, color: Colors.amber, size: 35),
                      Icon(Icons.star, color: Colors.amber, size: 35),
                      Icon(Icons.star, color: Colors.amber, size: 35),
                      Icon(Icons.star_half, color: Colors.amber, size: 35),
                    ],
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    ),
                    onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
                    child: Text("ENVIAR OPINIÓN", style: TextStyle(color: colorTema, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}