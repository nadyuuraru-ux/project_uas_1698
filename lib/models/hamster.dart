import 'hewan.dart';

class Hamster extends Hewan {
  final bool _agresif;
  
  Hamster(String nama, int umur, String jenisKelamin, String status, this._agresif)
      : super(nama, umur, jenisKelamin, status);

  @override
  void tampilkanInfo() {
    String agresiStatus = _agresif ? "Ya" : "Tidak";
    print("<<<Hamster>>> nama: $nama, umur: $umur, jenis kelamin: $jenisKelamin, status: $status, agresif: $agresiStatus");}
}