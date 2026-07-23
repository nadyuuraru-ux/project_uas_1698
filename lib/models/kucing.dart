import 'hewan.dart';

class Kucing extends Hewan {
  final String _ras;

  Kucing(String nama, int umur, String jenisKelamin, String status, this._ras)
      : super(nama, umur, jenisKelamin, status);

  @override
  void tampilkanInfo() {
    print("<<<Kucing>>> nama: $nama, umur: $umur, jenis kelamin: $jenisKelamin, status: $status, ras: $_ras");
  }
}