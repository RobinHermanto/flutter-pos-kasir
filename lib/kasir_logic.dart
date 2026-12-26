double hitungTotal(String nama, double? harga, int? jumlah) {
  if (nama.trim().isEmpty || harga == null || jumlah == null) {
    throw ArgumentError('Input tidak boleh kosong!');
  }
  if (harga <= 0 || jumlah <= 0) {
  throw ArgumentError('Harga dan Jumlah harus lebih dari 0!');
}
  return harga * jumlah;
}