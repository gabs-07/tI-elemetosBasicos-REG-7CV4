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
          Text(
            'Elementos de selección',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Permiten seleccionar opciones, activar/desactivar funciones o elegir entre alternativas. Son esenciales para personalizar la experiencia.',
            style: TextStyle(fontSize: 16, color: Colors.black87),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.teal.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: CheckboxListTile(
              title: const Text('CheckBox'),
              value: _check,
              activeColor: Colors.teal,
              onChanged: (val) {
                setState(() => _check = val ?? false);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(_check ? 'CheckBox activado' : 'CheckBox desactivado')),
                );
              },
            ),
          ),
          Card(
            color: Colors.amber.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                RadioListTile<String>(
                  title: const Text('Opción 1'),
                  value: 'Opción 1',
                  groupValue: _radio,
                  activeColor: Colors.teal,
                  onChanged: (val) {
                    setState(() => _radio = val ?? 'Opción 1');
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Seleccionaste Opción 1')),
                    );
                  },
                ),
                RadioListTile<String>(
                  title: const Text('Opción 2'),
                  value: 'Opción 2',
                  groupValue: _radio,
                  activeColor: Colors.teal,
                  onChanged: (val) {
                    setState(() => _radio = val ?? 'Opción 1');
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Seleccionaste Opción 2')),
                    );
                  },
                ),
              ],
            ),
          ),
          Card(
            color: Colors.teal.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: SwitchListTile(
              title: const Text('Switch'),
              value: _switch,
              activeColor: Colors.teal,
              onChanged: (val) {
                setState(() => _switch = val);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(_switch ? 'Switch activado' : 'Switch desactivado')),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
