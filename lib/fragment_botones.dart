import 'package:flutter/material.dart';


class FragmentBotones extends StatelessWidget {
  const FragmentBotones({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Botones',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Los botones permiten al usuario realizar acciones como enviar formularios, navegar o interactuar con la app.',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  icon: const Icon(Icons.touch_app),
                  label: const Text('Button'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('¡Botón presionado!')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.favorite, color: Colors.red, size: 32),
                      tooltip: 'ImageButton',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('¡ImageButton presionado!')),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    const Text('ImageButton', style: TextStyle(fontSize: 16)),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'FloatingActionButton:',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal),
                ),
                const Text('Botón flotante para acciones principales.'),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 24,
          right: 24,
          child: FloatingActionButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('¡FloatingActionButton!')),
              );
            },
            child: const Icon(Icons.add),
            backgroundColor: Colors.amber,
            foregroundColor: Colors.teal,
            tooltip: 'Agregar',
            elevation: 6,
          ),
        ),
      ],
    );
  }
}
