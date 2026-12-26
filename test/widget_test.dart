import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_kasir/main.dart';

void main() {
  group('Black-Box Testing UI Kasir Supermarket', () {

    testWidgets('Test 1: Menampilkan error saat tombol Hitung diklik dengan input kosong', (WidgetTester tester) async {
      await tester.pumpWidget(const KasirSupermarketApp());

      await tester.tap(find.byKey(const Key('btnHitung')));
      await tester.pumpAndSettle();

      // Mengecek adanya teks pesan error yang tidak kosong
      expect(find.textContaining('kosong'), findsOneWidget);
    });

    testWidgets('Test 2: Menampilkan total pembayaran yang valid saat input benar', (WidgetTester tester) async {
      await tester.pumpWidget(const KasirSupermarketApp());

      await tester.enterText(find.widgetWithText(TextField, 'Nama Produk'), 'Kopi');
      await tester.enterText(find.widgetWithText(TextField, 'Harga'), '10000');
      await tester.enterText(find.widgetWithText(TextField, 'Jumlah'), '2');

      await tester.tap(find.byKey(const Key('btnHitung')));
      await tester.pumpAndSettle();

      expect(find.textContaining('20.000'), findsOneWidget);
    });

    testWidgets('Test 3: Menampilkan error saat harga diisi 0', (WidgetTester tester) async {
      await tester.pumpWidget(const KasirSupermarketApp());

      await tester.enterText(find.widgetWithText(TextField, 'Nama Produk'), 'Kopi');
      await tester.enterText(find.widgetWithText(TextField, 'Harga'), '0');
      await tester.enterText(find.widgetWithText(TextField, 'Jumlah'), '2');

      await tester.tap(find.byKey(const Key('btnHitung')));
      await tester.pumpAndSettle();

      // Menggunakan find.textContaining agar fleksibel mencocokkan kata kunci error
      expect(find.textContaining('lebih dari 0'), findsOneWidget);
    });

  });
}