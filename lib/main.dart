import 'package:material_ui/material_ui.dart';
import 'package:edad_canina_flutter/view/pantalla_principal.dart';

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
