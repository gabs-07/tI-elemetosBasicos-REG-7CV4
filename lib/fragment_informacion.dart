import 'package:flutter/material.dart';

class FragmentInformacion extends StatefulWidget {
  const FragmentInformacion({Key? key}) : super(key: key);

  @override
  State<FragmentInformacion> createState() => _FragmentInformacionState();
}

class _FragmentInformacionState extends State<FragmentInformacion> {
  double _progress = 0.3;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Elementos de información',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          const Text(
            'Muestran información al usuario, como texto, imágenes o progreso de tareas. Son clave para comunicar y guiar.',
            style: TextStyle(fontSize: 16, color: Colors.black87),
          ),
          const SizedBox(height: 16),
          Card(
            color: Colors.teal.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: const [
                  Icon(Icons.text_fields, color: Colors.teal),
                  SizedBox(width: 8),
                  Expanded(child: Text('¡Hola! Soy un TextView (Text en Flutter).', style: TextStyle(fontSize: 18))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.amber.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  const Icon(Icons.image, color: Colors.amber),
                  const SizedBox(width: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Taj_Mahal_in_March_2004.jpg/320px-Taj_Mahal_in_March_2004.jpg',
                      height: 80,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('ImageView (Imagen de ejemplo)', style: TextStyle(fontSize: 16))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.teal.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.hourglass_bottom, color: Colors.teal),
                      SizedBox(width: 8),
                      Text('ProgressBar', style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Slider(
                    value: _progress,
                    onChanged: (v) => setState(() => _progress = v),
                    min: 0,
                    max: 1,
                    divisions: 10,
                    label: '${(_progress * 100).round()}%',
                    activeColor: Colors.amber,
                    thumbColor: Colors.teal,
                  ),
                  LinearProgressIndicator(
                    value: _progress,
                    backgroundColor: Colors.amber.withOpacity(0.2),
                    color: Colors.teal,
                    minHeight: 8,
                  ),
                  const SizedBox(height: 4),
                  Text('Progreso: ${(_progress * 100).round()}%', style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
