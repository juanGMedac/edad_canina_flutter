import 'package:flutter_test/flutter_test.dart';
import 'package:edad_canina_flutter/controller/edad_canina_controller.dart';

// Tests unitarios del CONTROLADOR ==> comprueban validación y texto del resultado
void main() {
  // controller ==> un objeto nuevo para todos los tests del archivo
  final EdadCaninaController controller = EdadCaninaController();

  group('validarEdad', () {
    test('devuelve null con una edad correcta', () {
      expect(controller.validarEdad('3'), isNull);
      expect(controller.validarEdad(' 5 '), isNull); // trim ==> admite espacios
    });

    test('campo vacío o null', () {
      expect(controller.validarEdad(''), 'Introduce la edad del perro');
      expect(controller.validarEdad('   '), 'Introduce la edad del perro');
      expect(controller.validarEdad(null), 'Introduce la edad del perro');
    });

    test('texto que no es un número entero', () {
      expect(controller.validarEdad('abc'), 'La edad debe ser un número entero');
      expect(controller.validarEdad('3.5'), 'La edad debe ser un número entero');
    });

    test('cero o negativo', () {
      expect(controller.validarEdad('0'), 'La edad debe ser mayor que 0');
      expect(controller.validarEdad('-2'), 'La edad debe ser mayor que 0');
    });
  });

  group('calcular', () {
    test('devuelve el mensaje con la edad humana', () {
      expect(controller.calcular('3'), 'Tu perro tiene 21 años humanos');
      expect(controller.calcular(' 10 '), 'Tu perro tiene 70 años humanos');
    });
  });
}
