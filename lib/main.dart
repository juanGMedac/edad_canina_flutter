import 'package:material_ui/material_ui.dart';
import 'package:edad_canina_flutter/model/perro.dart';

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

// PantallaPrincipal ==> pantalla con estado: el resultado cambia al pulsar el botón
class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  // GlobalKey<FormState> ==> "mando a distancia" del formulario: permite validarlo desde el botón
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _campoEdad = TextEditingController();
  String _resultado = 'El resultado aparecerá aquí';

  // validator ==> devuelve null si el valor es correcto, o el mensaje de error si no
  // String? ==> el ? indica que puede ser null (null safety)
  String? _validarEdad(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Introduce la edad del perro';
    }
    // tryParse ==> devuelve null si no es un número (NO lanza excepción)
    final int? edad = int.tryParse(valor.trim());
    if (edad == null) {
      return 'La edad debe ser un número entero';
    }
    // la regla "mayor que 0" ahora vive en el modelo
    if (!Perro.esEdadValida(edad)) {
      return 'La edad debe ser mayor que 0';
    }
    return null; // null ==> sin errores
  }

  void _calcular() {
    // validate ==> ejecuta los validator; si alguno falla, pinta el error y devuelve false
    // ! ==> "confío en que currentState no es null" (el Form ya está en pantalla)
    if (!_formKey.currentState!.validate()) {
      setState(() {
        _resultado = 'El resultado aparecerá aquí'; // borra un resultado anterior
      });
      return;
    }
    // parse ==> ya es seguro: el validator ha comprobado que es un número válido
    // Perro(...) ==> creamos un objeto del modelo (sin new, en Dart es opcional)
    final Perro perro = Perro(int.parse(_campoEdad.text.trim()));
    setState(() {
      // ${...} ==> llaves obligatorias al insertar una expresión, no solo una variable
      _resultado = 'Tu perro tiene ${perro.edadHumana} años humanos';
    });
  }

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
        // Form ==> agrupa los campos que se validan juntos
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // TextFormField ==> un TextField que admite validator
              TextFormField(
                controller: _campoEdad,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Edad del perro (años)',
                  border: OutlineInputBorder(),
                ),
                validator: _validarEdad, // como editText.setError(...)
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _calcular,
                child: const Text('Calcular'),
              ),
              const SizedBox(height: 24),
              Text(
                _resultado,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
