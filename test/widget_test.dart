import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:risman/main.dart';

void main() {
  void ukuranLayar(WidgetTester tester) {
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  testWidgets('Halaman awal menampilkan form Daftar Akun', (WidgetTester tester) async {
    ukuranLayar(tester);
    await tester.pumpWidget(const MyApp());

    expect(find.text('🚗 Rental Mobil Prima'), findsOneWidget);
    expect(find.text('Daftar Akun'), findsOneWidget);
  });

  testWidgets('Daftar dengan kolom kosong menampilkan pesan error', (WidgetTester tester) async {
    ukuranLayar(tester);
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.widgetWithText(ElevatedButton, 'Daftar'));
    await tester.pump();

    expect(find.text('Harap isi semua kolom!'), findsOneWidget);
  });

  testWidgets('Tombol pindah halaman Daftar <-> Masuk berfungsi', (WidgetTester tester) async {
    ukuranLayar(tester);
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Sudah punya akun? Masuk'));
    await tester.pump();
    expect(find.text('Belum punya akun? Daftar'), findsOneWidget);

    await tester.tap(find.text('Belum punya akun? Daftar'));
    await tester.pump();
    expect(find.text('Daftar Akun'), findsOneWidget);
  });

  testWidgets('Navigasi ke Daftar Mobil menampilkan daftar mobil', (WidgetTester tester) async {
    ukuranLayar(tester);
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Daftar Mobil'));
    await tester.pump();

    expect(find.text('Toyota Avanza'), findsOneWidget);
    expect(find.text('Toyota Fortuner'), findsOneWidget);
  });
}