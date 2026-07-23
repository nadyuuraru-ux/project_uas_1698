import 'dart:io';

import 'package:project_uas/controller/manager.dart';
import 'package:project_uas/models/hamster.dart';
import 'package:project_uas/models/kucing.dart';

void main() async {
  Manager manager = Manager();

  print('============ Menu Pengelolaan Pet Shelter =============');
  print('1. Tambah Hewan');
  print('2. Tampilkan Info Hewan');
  print('3. Cari Hewan');
  print('4. Hapus Hewan');
  print('5. Total Hewan');
  print('6. Simpan Data');
  print('7. Keluar');
  
  try {
    //cth penggunaan

    //tambah hewan
    manager.tambahHewan(Hamster('Hello emmy', 2, 'Jantan', 'Sehat', true));
    manager.tambahHewan(Kucing('Agus Asparagus', 3, 'Betina', 'Sehat', 'Persia'));
    manager.tambahHewan(Hamster('Timmy', 1, 'Betina', 'Sakit', false));

    //info hewan
    print('\nInfo hewan:');
    manager.tampilkanSemuaInfo();

    //cari hewan
    print('\nMencari hamster "Hello emmy":');
    manager.cariHewan('Hello emmy');

    //total hewan
    print('\ntotal hewan:');
    var jumlahHewan = manager.hitungJumlahHewan();
    print('Jumlah Hamster: ${jumlahHewan['Hamster']}');
    print('Jumlah Kucing: ${jumlahHewan['Kucing']}');

    //hapus hewan
    print('\nHapus hewan "Agus Asparagus":');
    manager.hapusHewan('Agus Asparagus');

    //info hewan setelah dihapus
    print('\nInfo hewan setelah dihapus:');
    manager.tampilkanSemuaInfo();

    print(" ");

    //simpan data
    await manager.simpanData();
  } catch (e) {
    print(e);
  }
}