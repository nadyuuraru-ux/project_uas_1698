import 'package:project_uas/models/hamster.dart';
import 'package:project_uas/models/hewan.dart';
import 'package:project_uas/models/kucing.dart';

class Manager {
  final List<Hewan> _hewanList = [];

  void tambahHewan(Hewan hewan) {
    _hewanList.add(hewan);
  }

  void tampilkanSemuaInfo() {
    for (var hewan in _hewanList) {
      hewan.tampilkanInfo();
    }
  }

  void cariHewan(String keyword) {
    var cariHewan = _hewanList.where((hewan) => hewan.nama == keyword).toList();
    if (cariHewan.isNotEmpty) {
      for (var hewan in cariHewan) {
        hewan.tampilkanInfo();
      }
    } else {
      print('$keyword tidak ada dalam daftar!');
    }
  }

  Map<String, int> hitungJumlahHewan() {
  return _hewanList.fold({
    'Hamster': 0, 
    'Kucing': 0
  }, (map, hewan) {
    if (hewan is Hamster) {
      map['Hamster'] = map['Hamster']! + 1;
    } else if (hewan is Kucing) {
      map['Kucing'] = map['Kucing']! + 1;
    }
    return map;
  });
  }

  void hapusHewan(String keyword) {
    var cariHewan = _hewanList.where((hewan) => hewan.nama == keyword).toList();
    if (cariHewan.isNotEmpty) {
      _hewanList.removeWhere((hewan) => hewan.nama == keyword);
      print('$keyword berhasil dihapus dari daftar!');
    } else {
      print('$keyword tidak ada dalam daftar!');
    }
  }

  Future<void> simpanData() async {
    print('Menyimpan...');
    await Future.delayed(Duration(seconds: 1));
    print('Data berhasil disimpan!');
  }
}