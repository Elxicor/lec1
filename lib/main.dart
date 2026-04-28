import 'package:flutter/material.dart';
import 'view/ejercicio_view.dart';

void main() {
  runApp(const MiPrimeraApp());
}

class MiPrimeraApp extends StatelessWidget {
  const MiPrimeraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lección 1',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const NumerosPage(),
    );
  }
}