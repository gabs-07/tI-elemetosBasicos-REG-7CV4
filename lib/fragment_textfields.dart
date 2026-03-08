import 'package:flutter/material.dart';

class FragmentTextFields extends StatelessWidget {
  const FragmentTextFields({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextEditingController _controller = TextEditingController();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TextFields (EditText)',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Los TextFields permiten al usuario ingresar texto. Son útiles para formularios, búsquedas y más.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Escribe algo',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Texto ingresado: \'${_controller.text}\'')),
              );
            },
            child: const Text('Mostrar texto'),
          ),
        ],
      ),
    );
  }
}
