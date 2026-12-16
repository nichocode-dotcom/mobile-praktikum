import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_2/add_user.dart';

void main() {
  testWidgets('form mahasiswa memvalidasi semua kolom sebelum dikirim', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: SimpanUserPage()),
    );

    await tester.tap(find.widgetWithText(ElevatedButton, 'Simpan mahasiswa'));
    await tester.pumpAndSettle();
    expect(find.text('NIM harus diisi'), findsOneWidget);
    expect(find.text('Nama mahasiswa harus diisi'), findsOneWidget);
    expect(find.text('Program studi harus diisi'), findsOneWidget);
    expect(find.text('Masukkan tahun angkatan yang valid'), findsOneWidget);
    expect(find.text('Masukkan alamat email yang valid'), findsOneWidget);
  });
}
