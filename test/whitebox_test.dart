import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_kasir/kasir_logic.dart';

void main() {
  group('White-Box Testing Logika Kasir', () {
    
    // Test Case 1: Validasi Input Kosong
    test('Test 1: Harus throw error jika nama produk kosong', () {
      expect(
        () => hitungTotal('', 10000, 2),
        throwsA(isA<ArgumentError>().having(
          (e) => e.message,
          'message',
          'Input tidak boleh kosong!',
        )),
      );
    });

    // Test Case 2: Validasi Harga <= 0
    test('Test 2: Harus throw error jika harga <= 0', () {
      expect(
        () => hitungTotal('Kopi', 0, 2),
        throwsA(isA<ArgumentError>().having(
          (e) => e.message,
          'message',
          'Harga dan Jumlah harus lebih dari 0!',
        )),
      );
    });

    // Test Case 3: Return Total Valid
    test('Test 3: Harus mengembalikan nilai total yang akurat', () {
      double total = hitungTotal('Kopi', 10000, 2);
      expect(total, equals(20000.0));
    });

  });
}