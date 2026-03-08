import 'package:flutter/material.dart';

class FragmentListas extends StatelessWidget {
  const FragmentListas({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final maravillas = [
      'Gran Muralla China',
      'Petra',
      'Cristo Redentor',
      'Machu Picchu',
      'Chichén Itzá',
      'Coliseo Romano',
      'Taj Mahal',
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Listas (ListView)',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Las listas muestran colecciones de elementos desplazables, útiles para menús, catálogos, etc.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: maravillas.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.star),
                title: Text(maravillas[index]),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Seleccionaste: ${maravillas[index]}')),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
