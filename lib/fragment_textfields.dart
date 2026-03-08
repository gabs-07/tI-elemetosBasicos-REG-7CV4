import 'package:flutter/material.dart';


class FragmentTextFields extends StatefulWidget {
  const FragmentTextFields({Key? key}) : super(key: key);

  @override
  State<FragmentTextFields> createState() => _FragmentTextFieldsState();
}

class _FragmentTextFieldsState extends State<FragmentTextFields> {
  final TextEditingController _controller = TextEditingController();
  String _textoMostrado = '';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'TextFields (EditText)',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Los TextFields permiten al usuario ingresar texto, como en formularios o búsquedas. Son esenciales para la interacción.',
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Escribe algo',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.teal, width: 2),
                ),
                prefixIcon: const Icon(Icons.edit, color: Colors.teal),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              icon: const Icon(Icons.send),
              label: const Text('Mostrar texto'),
              onPressed: () {
                setState(() {
                  _textoMostrado = _controller.text;
                });
                if (_controller.text.trim().isNotEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Texto ingresado: "${_controller.text}"')),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            if (_textoMostrado.isNotEmpty)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.text_fields, color: Colors.teal),
                    const SizedBox(width: 8),
                    Expanded(child: Text(_textoMostrado, style: const TextStyle(fontSize: 18))),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
