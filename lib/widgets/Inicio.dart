import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    // Color oscuro del diseño original
    final Color colorOscuro = const Color(0xFF1E272E);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- HEADER OSCURO (PANTALLA COMPLETA) ---
          Container(
            padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 20),
            color: colorOscuro,
            child: Column(
              children: [
                // Fila de iconos superior
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.home_outlined, color: Colors.white),
                    Icon(Icons.menu, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 20),
                // Barra de búsqueda blanca con lupa
                Container(
                  height: 45,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      const Expanded(child: SizedBox()), // Espacio central
                      Icon(Icons.search, color: colorOscuro), // Lupa derecha
                    ],
                  ),
                ),
              ],
            ),
          ),

          // --- CUERPO BLANCO (IMAGEN Y DATOS) ---
          Expanded(
            child: Container(
              width: double.infinity,
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // REEMPLAZA CON TU NOMBRE REAL Y GRUPO
                  const Text(
                    "Maximiliano Lira - GRUPO 6TO I",
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 16,
                      color: Colors.black54
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Imagen de la viajera desde GitHub
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Image.network(
                        'https://raw.githubusercontent.com/LiraRodriguezMaximiliano/imagenes-para-flutter-6I-11-02-26/refs/heads/main/I1.PNG',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) => 
                          const Icon(Icons.travel_explore, size: 100, color: Colors.black12),
                      ),
                    ),
                  ),

                  // Botón EXPLORE redondeado
                  Padding(
                    padding: const EdgeInsets.only(bottom: 30),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorOscuro,
                        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                        shape: const StadiumBorder(),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/pantalla2');
                      },
                      child: const Text(
                        "EXPLORE",
                        style: TextStyle(
                          color: Colors.white,
                          letterSpacing: 2,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- FOOTER OSCURO ---
          Container(
            height: 50,
            width: double.infinity,
            decoration: BoxDecoration(
              color: colorOscuro,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}