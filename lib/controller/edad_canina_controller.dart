import 'package:edad_canina_flutter/model/perro.dart';

// Controlador ==> traduce entre la vista (textos) y el modelo (objetos Perro)
// No importa material_ui: no sabe nada de widgets
class EdadCaninaController {
  // validarEdad ==> null si es correcto; mensaje de error si no (lo que espera un validator)
  String? validarEdad(String? texto) {
    if (texto == null || texto.trim().isEmpty) {
      return 'Introduce la edad del perro';
    }
    // tryParse ==> devuelve null si no es un número (NO lanza excepción)
    final int? edad = int.tryParse(texto.trim());
    if (edad == null) {
      return 'La edad debe ser un número entero';
    }
    if (!Perro.esEdadValida(edad)) {
      return 'La edad debe ser mayor que 0';
    }
    return null; // null ==> sin errores
  }

  // calcular ==> solo se llama con un texto YA validado
  String calcular(String texto) {
    final Perro perro = Perro(int.parse(texto.trim()));
    // ${...} ==> llaves obligatorias al insertar una expresión, no solo una variable
    return 'Tu perro tiene ${perro.edadHumana} años humanos';
  }
}
