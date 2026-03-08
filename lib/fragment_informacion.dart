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
          const Text(
            'Elementos de información',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Muestran información al usuario, como texto, imágenes o progreso de tareas.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 16),
          const Text('TextView:'),
          const Text('¡Hola! Soy un TextView (Text en Flutter).'),
          const SizedBox(height: 8),
          const Text('ImageView:'),
          Image.network(
            'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Taj_Mahal_in_March_2004.jpg/320px-Taj_Mahal_in_March_2004.jpg',
            height: 120,
          ),
          const SizedBox(height: 8),
          const Text('ProgressBar:'),
          Slider(
            value: _progress,
            onChanged: (v) => setState(() => _progress = v),
          ),
          LinearProgressIndicator(value: _progress),
        ],
      ),
    );
  }
}
