
import 'package:flutter/material.dart';
import 'fragment_textfields.dart';
import 'fragment_botones.dart';
import 'fragment_seleccion.dart';
import 'fragment_listas.dart';
import 'fragment_informacion.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Interfaz Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
          primary: Colors.teal,
          secondary: Colors.amber,
        ),
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontFamily: 'Montserrat', fontWeight: FontWeight.bold, fontSize: 24, color: Colors.teal),
          bodyMedium: TextStyle(fontFamily: 'Montserrat', fontSize: 16, color: Colors.black87),
        ),
        fontFamily: 'Montserrat',
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.amber,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: Colors.teal,
          contentTextStyle: TextStyle(color: Colors.white, fontSize: 16),
        ),
        sliderTheme: SliderThemeData(
          activeTrackColor: Colors.amber,
          thumbColor: Colors.teal,
          overlayColor: Colors.teal.withOpacity(0.2),
        ),
      ),
      home: const MyHomePage(title: 'Demo Interfaz Flutter'),
    );
  }
}


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  static final List<Widget> _fragments = [
    FragmentTextFields(),
    FragmentBotones(),
    FragmentSeleccion(),
    Expanded(child: FragmentListas()),
    FragmentInformacion(),
  ];

  static final List<String> _titles = [
    'TextFields',
    'Botones',
    'Selección',
    'Listas',
    'Información',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _selectedIndex == 3
          ? Column(children: [Expanded(child: FragmentListas())])
          : _fragments[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.text_fields), label: 'TextField'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_button), label: 'Botones'),
          BottomNavigationBarItem(icon: Icon(Icons.toggle_on), label: 'Selección'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Listas'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Info'),
        ],
        selectedFontSize: 14,
        unselectedFontSize: 12,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
