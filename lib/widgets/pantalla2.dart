import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos el color azul para toda la pantalla
    final Color colorAzulPrincipal = const Color(0xFF283593); 

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // --- HEADER AZUL ---
          Container(
            padding: const EdgeInsets.only(top: 50, left: 16, right: 16, bottom: 20),
            color: colorAzulPrincipal, // Aplicando el color azul
            child: const Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(Icons.home_outlined, color: Colors.white),
                    Icon(Icons.menu, color: Colors.white),
                  ],
                ),
                SizedBox(height: 15),
                Text(
                  "CHOOSE",
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 20, 
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
          ),

          // --- GRID DE CASAS ---
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                childAspectRatio: 0.8, // Espacio para la línea azul de abajo
                children: [
                  _buildHouseItem(colorAzulPrincipal),
                  _buildHouseItem(colorAzulPrincipal),
                  _buildHouseItem(colorAzulPrincipal),
                  _buildHouseItem(colorAzulPrincipal),
                ],
              ),
            ),
          ),

          const Divider(thickness: 1, color: Colors.black26, indent: 20, endIndent: 20),

          // --- SECCIÓN DE FECHAS ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 10),
            child: Column(
              children: [
                _buildDateInput(colorAzulPrincipal),
                const SizedBox(height: 10),
                _buildDateInput(colorAzulPrincipal),
              ],
            ),
          ),

          // --- BOTÓN BOOK AZUL ---
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: colorAzulPrincipal, // Aplicando el color azul
                padding: const EdgeInsets.symmetric(horizontal: 70, vertical: 15),
                shape: const StadiumBorder(),
              ),
              onPressed: () => Navigator.pushNamed(context, '/pantalla3'),
              child: const Text("BOOK", style: TextStyle(color: Colors.white)),
            ),
          ),

          // Footer azul
          Container(height: 40, color: colorAzulPrincipal),
        ],
      ),
    );
  }

  // Widget: El texto "Suite Premium" va DENTRO del cuadro azul
  Widget _buildHouseItem(Color colorA) {
    return Column(
      children: [
        // 1. EL CUADRO (Contenedor con borde azul)
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: colorA, width: 1.5), // Borde azul
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home_work_outlined, size: 50, color: colorA),
                const SizedBox(height: 5),
                // TEXTO DENTRO DEL CUADRO
                Text(
                  "Suite Premium", 
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: colorA),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // 2. LÍNEA AZUL FUERA DEL CUADRO
        Container(
          height: 6,
          width: 45,
          decoration: BoxDecoration(
            color: colorA, // Línea azul
            borderRadius: BorderRadius.circular(5),
          ),
        ),
      ],
    );
  }

  Widget _buildDateInput(Color colorA) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 35,
            decoration: BoxDecoration(
              border: Border.all(color: colorA), // Borde del input azul
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Icon(Icons.calendar_month_outlined, size: 30, color: colorA),
      ],
    );
  }
}