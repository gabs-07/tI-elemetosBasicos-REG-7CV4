import 'package:flutter/material.dart';

class FragmentBotones extends StatelessWidget {
  const FragmentBotones({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Botones',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Los botones permiten al usuario realizar acciones como enviar formularios o navegar.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡Botón presionado!')),
              );
            },
            child: const Text('Button'),
          ),
          const SizedBox(height: 8),
          IconButton(
            icon: const Icon(Icons.favorite, color: Colors.red),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡ImageButton presionado!')),
              );
            },
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡FloatingActionButton!')),
              );
            },
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
