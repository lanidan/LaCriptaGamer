import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:la_cripta_gamer/main.dart';

void main() {
  testWidgets('muestra el acceso de demostración', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CriptaGamerApp());

    expect(find.text('LA CRIPTA\nGAMER'), findsOneWidget);
    expect(find.text('Acceso de demostración'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    expect(tester.takeException(), isNull);
  });

  testWidgets('informa cuando las credenciales son incorrectas', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const CriptaGamerApp());
    await tester.enterText(
      find.byType(TextField).at(0),
      'incorrecto@correo.com',
    );
    await tester.enterText(find.byType(TextField).at(1), '123');
    await tester.tap(find.text('INICIAR SESIÓN'));
    await tester.pump();

    expect(find.textContaining('Credenciales incorrectas'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
