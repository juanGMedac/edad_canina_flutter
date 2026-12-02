import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:edad_canina_flutter/main.dart';

// Test de WIDGET ==> monta la app en memoria (sin emulador) y simula al usuario
void main() {
  testWidgets('calcula 3 -> 21 años humanos', (WidgetTester tester) async {
    // pumpWidget ==> construye la app; await ==> espera a que termine
    await tester.pumpWidget(const EdadCaninaApp());

    // enterText ==> escribe en el campo; tap ==> pulsa el botón
    await tester.enterText(find.byType(TextFormField), '3');
    await tester.tap(find.text('Calcular'));
    // pump ==> repinta la pantalla tras el setState
    await tester.pump();

    expect(find.text('Tu perro tiene 21 años humanos'), findsOneWidget);
  });

  testWidgets('campo vacío muestra el error', (WidgetTester tester) async {
    await tester.pumpWidget(const EdadCaninaApp());

    await tester.tap(find.text('Calcular'));
    await tester.pump();

    expect(find.text('Introduce la edad del perro'), findsOneWidget);
    expect(find.text('El resultado aparecerá aquí'), findsOneWidget);
  });
}
