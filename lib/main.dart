import 'package:material_ui/material_ui.dart';
import 'package:edad_canina_flutter/controller/edad_canina_controller.dart';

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
  // _campoEdad ==> TextEditingController del campo (no confundir con el controlador MVC)
  final TextEditingController _campoEdad = TextEditingController();
  String _resultado = 'El resultado aparecerá aquí';
  // _controller ==> controlador del patrón MVC: la vista le delega validar y calcular
  final EdadCaninaController _controller = EdadCaninaController();

  void _calcular() {
    // validate ==> ejecuta los validator; si alguno falla, pinta el error y devuelve false
    // ! ==> "confío en que currentState no es null" (el Form ya está en pantalla)
    if (!_formKey.currentState!.validate()) {
      setState(() {
        _resultado = 'El resultado aparecerá aquí'; // borra un resultado anterior
      });
      return;
    }
    // la vista ya no calcula: le pide el texto del resultado al controlador
    setState(() {
      _resultado = _controller.calcular(_campoEdad.text);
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
                validator: _controller.validarEdad, // la vista delega la validación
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
