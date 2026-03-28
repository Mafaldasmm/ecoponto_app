import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:ecoponto_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Validar fluxo de reporte de ecoponto cheio', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    await Future.delayed(const Duration(seconds: 2));

    await tester.tap(find.text('Report Status'));
    await tester.pumpAndSettle();
    await Future.delayed(const Duration(seconds: 2));

    // 1. Selecionar a opção "Full" (Ecoponto Cheio) [cite: 11]
    await tester.tap(find.text('Full'));
    await tester.pumpAndSettle();
    await Future.delayed(const Duration(seconds: 2));


    // 2. Clicar em "Confirm Report" [cite: 44]
    await tester.tap(find.byKey(const Key('confirm_report_btn')));
    await tester.pumpAndSettle();
    await Future.delayed(const Duration(seconds: 5));


    // 3. Verificar se a mensagem de agradecimento aparece [cite: 12]
    expect(find.text('Obrigado pela sua contribuição!'), findsOneWidget);
  });
}