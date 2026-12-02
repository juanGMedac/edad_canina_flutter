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

// PantallaPrincipal ==> sigue SIN estado: de momento solo pintamos la interfaz
class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EdadCanina'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      // Padding ==> margen interior alrededor de todo el contenido
      body: Padding(
        padding: const EdgeInsets.all(16),
        // Column ==> coloca a sus hijos uno debajo de otro (LinearLayout vertical)
        child: Column(
          // stretch ==> los hijos ocupan todo el ancho (match_parent)
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TextField ==> campo de texto (EditText)
            const TextField(
              keyboardType: TextInputType.number, // teclado numérico
              decoration: InputDecoration(
                labelText: 'Edad del perro (años)', // como android:hint
                border: OutlineInputBorder(),
              ),
            ),
            // SizedBox ==> hueco fijo entre widgets (margin)
            const SizedBox(height: 16),
            // ElevatedButton ==> botón (Button)
            ElevatedButton(
              onPressed: () {
                // la lógica llega en el paso 4
              },
              child: const Text('Calcular'),
            ),
            const SizedBox(height: 24),
            // Text ==> zona del resultado (TextView)
            Text(
              'El resultado aparecerá aquí',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}
