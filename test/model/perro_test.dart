import 'package:flutter_test/flutter_test.dart';
import 'package:edad_canina_flutter/model/perro.dart';

// Tests unitarios del MODELO ==> no necesitan emulador ni interfaz
void main() {
  // group ==> agrupa tests relacionados (como una clase de test en JUnit)
  group('Perro', () {
    test('edadHumana multiplica la edad por 7', () {
      // expect(valorReal, valorEsperado) ==> como assertEquals(esperado, real) en JUnit
      expect(Perro(3).edadHumana, 21);
      expect(Perro(1).edadHumana, 7);
      expect(Perro(10).edadHumana, 70);
    });

    test('esEdadValida acepta edades mayores que 0', () {
      expect(Perro.esEdadValida(1), isTrue);
      expect(Perro.esEdadValida(15), isTrue);
    });

    test('esEdadValida rechaza 0 y negativos', () {
      expect(Perro.esEdadValida(0), isFalse);
      expect(Perro.esEdadValida(-2), isFalse);
    });
  });
}
