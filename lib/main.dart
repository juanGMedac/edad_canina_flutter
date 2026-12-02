import 'package:material_ui/material_ui.dart';

// main ==> punto de entrada: arranca la app
void main() {
  runApp(const EdadCaninaApp());
}

// EdadCaninaApp ==> raíz de la app: tema, título y pantalla inicial
class EdadCaninaApp extends StatelessWidget {
  const EdadCaninaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EdadCanina',
      debugShowCheckedModeBanner: false, // quita la etiqueta "DEBUG"
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.brown),
      ),
      home: const PantallaPrincipal(),
    );
  }
}

// PantallaPrincipal ==> de momento SIN estado: solo estructura (AppBar + cuerpo)
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold ==> "andamio" de una pantalla Material: barra superior, cuerpo...
    return Scaffold(
      appBar: AppBar(
        title: const Text('EdadCanina'),
        // Theme.of(context) ==> lee los colores del tema definido en MaterialApp
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // Center ==> centra a su hijo en el espacio disponible
      body: const Center(
        child: Text('Aquí irá la calculadora 🐶'),
      ),
    );
  }
}
