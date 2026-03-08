
/// Este fragmento muestra una lista de las Siete Maravillas del Mundo Moderno.
/// Cada elemento representa una de estas maravillas y permite al usuario seleccionarla.
/// Utiliza un ListView para mostrar la colección de manera desplazable y visual.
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

    final descripciones = [
      'La Gran Muralla China es una antigua fortificación construida para proteger el imperio chino de invasiones.',
      'Petra es una ciudad arqueológica en Jordania famosa por su arquitectura excavada en la roca.',
      'El Cristo Redentor es una estatua de Jesucristo en Río de Janeiro, Brasil, símbolo de la ciudad.',
      'Machu Picchu es una antigua ciudad inca en Perú, famosa por su impresionante ubicación en la montaña.',
      'Chichén Itzá es una antigua ciudad maya en México, conocida por su pirámide de Kukulkán.',
      'El Coliseo Romano es un anfiteatro en Roma, Italia, famoso por sus espectáculos de gladiadores.',
      'El Taj Mahal es un mausoleo de mármol blanco en la India, símbolo de amor eterno.',
    ];
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Listas (ListView)',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Las listas muestran colecciones de elementos desplazables, útiles para menús, catálogos, etc. Permiten organizar información de forma visual y práctica.',
            style: TextStyle(fontSize: 16, color: Colors.black87),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: maravillas.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) => Card(
                color: Colors.teal.withOpacity(0.08),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.amber,
                    child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
                  ),
                  title: Text(maravillas[index], style: const TextStyle(fontWeight: FontWeight.bold)),
                  trailing: const Icon(Icons.arrow_forward_ios, color: Colors.teal),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              maravillas[index],
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(descripciones[index]),
                          ],
                        ),
                        duration: const Duration(seconds: 5),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
