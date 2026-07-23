class DataTidakValid implements Exception {
  final String pesan;

  DataTidakValid(this.pesan);

  @override
  String toString() => 'ERROR! : $pesan';
}