import 'package:flutter/material.dart';
import 'package:myapp/widgets/Inicio.dart';
import 'package:myapp/widgets/pantalla2.dart';
import 'package:myapp/widgets/pantalla3.dart';


void main() {
  runApp(const MiAppViajes());
}

class MiAppViajes extends StatelessWidget {
  const MiAppViajes({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UI_Exa1_0627',
      // Definición de rutas nombradas exclusivamente en main
      initialRoute: '/',
      routes: {
        '/': (context) => const Inicio(),
        '/pantalla2': (context) => const Pantalla2(),
        '/pantalla3': (context) => const Pantalla3(),
      },
    );
  }
}