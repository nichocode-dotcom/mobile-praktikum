import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_2/add_user.dart';

void main() {
  testWidgets('form user memvalidasi nama dan password sebelum dikirim', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: SimpanUserPage()),
    );

    await tester.tap(find.widgetWithText(ElevatedButton, 'Simpan user'));
    await tester.pumpAndSettle();
    expect(find.text('Nama harus diisi'), findsOneWidget);
    expect(find.text('Password harus diisi'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextFormField, 'Nama'), 'Nicho');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'abc',
    );
    await tester.tap(find.byType(ElevatedButton).last);
    await tester.pumpAndSettle();

    expect(find.text('Password minimal 6 karakter'), findsOneWidget);
  });
}
