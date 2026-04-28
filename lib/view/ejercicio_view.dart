import 'package:flutter/material.dart';
import '../controller/ejercicio_controller.dart';

// Átomos

class Label extends StatelessWidget {
  final String texto;
  const Label(this.texto, {super.key});

  @override
  Widget build(BuildContext context) => Text(
    texto,
    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
  );
}

class PryButton extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;

  const PryButton({super.key, required this.texto, required this.onPressed});

  @override
  Widget build(BuildContext context) => ElevatedButton(
    onPressed: onPressed,
    child: Text(texto),
  );
}

class NumberField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;

  const NumberField({super.key, required this.controller, required this.hint});

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    keyboardType: const TextInputType.numberWithOptions(
      decimal: true,
      signed: true,
    ),
    decoration: InputDecoration(
      labelText: hint,
      border: const OutlineInputBorder(),
      isDense: true,
      contentPadding:
      const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
    ),
  );
}

//  Molécula

class DecaInput extends StatelessWidget {
  final List<TextEditingController> controllers;

  const DecaInput({super.key, required this.controllers});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Row(
          children: [
            Expanded(child: NumberField(controller: controllers[0], hint: 'N1')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[1], hint: 'N2')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[2], hint: 'N3')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[3], hint: 'N4')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[4], hint: 'N5')),
          ],
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            Expanded(child: NumberField(controller: controllers[5], hint: 'N6')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[6], hint: 'N7')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[7], hint: 'N8')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[8], hint: 'N9')),
            const SizedBox(width: 6),
            Expanded(child: NumberField(controller: controllers[9], hint: 'N10')),
          ],
        ),

      ],
    );
  }
}

// Organismo

class CardDiezNumeros extends StatefulWidget {
  const CardDiezNumeros({super.key});

  @override
  State<CardDiezNumeros> createState() => _CardDiezNumerosState();
}

class _CardDiezNumerosState extends State<CardDiezNumeros> {

  final List<TextEditingController> _controllers =
  List.generate(10, (_) => TextEditingController());

  String _resultado = '';

  final _controller = EjercicioController();

  void _calcular() {
    List<String> textos = [];
    for (TextEditingController c in _controllers) {
      textos.add(c.text);
    }
    setState(() {
      _resultado = _controller.procesar(textos);
    });
  }

  @override
  void dispose() {
    for (TextEditingController c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Label('Ingrese 10 valores'),
            const SizedBox(height: 12),
            DecaInput(controllers: _controllers),
            const SizedBox(height: 12),
            PryButton(texto: 'Calcular', onPressed: _calcular),
            const SizedBox(height: 12),
            if (_resultado.isNotEmpty) Label(_resultado),
          ],
        ),
      ),
    );
  }
}

// Página

class NumerosPage extends StatelessWidget {
  const NumerosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lección 1'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: const CardDiezNumeros(),
      ),
    );
  }
}