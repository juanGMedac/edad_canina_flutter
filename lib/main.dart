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

// PantallaPrincipal ==> ahora CON estado: el resultado cambia al pulsar el botón
class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  // createState ==> crea el objeto State que guarda los datos de la pantalla
  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

// _PantallaPrincipalState ==> aquí viven los datos y la lógica (el _ lo hace privado)
class _PantallaPrincipalState extends State<PantallaPrincipal> {
  // TextEditingController ==> permite leer lo que escribe el usuario (editText.getText())
  final TextEditingController _campoEdad = TextEditingController();
  // _resultado ==> dato que cambia; al modificarlo con setState se repinta la pantalla
  String _resultado = 'El resultado aparecerá aquí';

  void _calcular() {
    // int.parse ==> convierte texto a entero (Integer.parseInt). ¡Sin validar todavía!
    final int edad = int.parse(_campoEdad.text);
    final int edadHumana = edad * 7;
    // setState ==> cambia el dato Y avisa a Flutter de que vuelva a llamar a build()
    setState(() {
      _resultado = 'Tu perro tiene $edadHumana años humanos';
    });
  }

  // dispose ==> libera el controlador al cerrar la pantalla (como onDestroy)
  @override
  void dispose() {
    _campoEdad.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EdadCanina'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _campoEdad, // conecta el campo con el controlador
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Edad del perro (años)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _calcular, // referencia al método (sin paréntesis)
              child: const Text('Calcular'),
            ),
            const SizedBox(height: 24),
            Text(
              _resultado, // muestra el dato del estado
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}
