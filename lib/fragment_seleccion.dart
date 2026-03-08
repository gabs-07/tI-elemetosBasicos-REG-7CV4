import 'package:flutter/material.dart';

class FragmentSeleccion extends StatefulWidget {
  const FragmentSeleccion({Key? key}) : super(key: key);

  @override
  State<FragmentSeleccion> createState() => _FragmentSeleccionState();
}

class _FragmentSeleccionState extends State<FragmentSeleccion> {
  bool _check = false;
  String _radio = 'Opción 1';
  bool _switch = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Elementos de selección',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Permiten seleccionar opciones, activar/desactivar funciones o elegir entre alternativas.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          CheckboxListTile(
            title: const Text('CheckBox'),
            value: _check,
            onChanged: (val) => setState(() => _check = val ?? false),
          ),
          RadioListTile<String>(
            title: const Text('Opción 1'),
            value: 'Opción 1',
            groupValue: _radio,
            onChanged: (val) => setState(() => _radio = val ?? 'Opción 1'),
          ),
          RadioListTile<String>(
            title: const Text('Opción 2'),
            value: 'Opción 2',
            groupValue: _radio,
            onChanged: (val) => setState(() => _radio = val ?? 'Opción 1'),
          ),
          SwitchListTile(
            title: const Text('Switch'),
            value: _switch,
            onChanged: (val) => setState(() => _switch = val),
          ),
        ],
      ),
    );
  }
}
