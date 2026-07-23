class Hewan {
  String _nama;
  int _umur;
  String _jenisKelamin;
  String _status;

  Hewan(this._nama, this._umur, this._jenisKelamin, this._status);

  String get nama => _nama;
  int get umur => _umur;
  String get jenisKelamin => _jenisKelamin;
  String get status => _status;

  set umur(int value) {
    if (value < 0) {
      throw Exception('Umur tidak boleh negatif');
    }
    _umur = value;
  }

  void tampilkanInfo() {
  }
}