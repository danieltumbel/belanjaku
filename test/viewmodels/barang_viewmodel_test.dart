import 'package:flutter_test/flutter_test.dart';
import 'package:belanjaku/data/repositories/fake_barang_repository.dart';
import 'package:belanjaku/models/barang.dart';
import 'package:belanjaku/viewmodels/barang_viewmodel.dart';

void main() {
  test('fetchBarangList mengisi list dan memberi tahu listener', () async {
    final repo = FakeBarangRepository(initialItems: [
      const Barang(idBarang: 1, namaBarang: 'Beras', jumlah: 2, satuan: 'kg'),
    ]);
    final vm = BarangViewModel(repo);
    var dipanggil = 0;
    vm.addListener(() => dipanggil++);

    await vm.fetchBarangList();

    expect(vm.barangList.length, 1);
    expect(vm.sedangMemuat, isFalse);
    expect(dipanggil, 2); // sekali saat mulai memuat, sekali saat selesai
  });

  test('fetchBarangList gagal: gagalMemuat true dan sedangMemuat false', () async {
    final repo = FakeBarangRepository(shouldThrow: true);
    final vm = BarangViewModel(repo);

    await vm.fetchBarangList();

    expect(vm.gagalMemuat, isTrue);
    expect(vm.sedangMemuat, isFalse);
    expect(vm.kosong, isFalse);
  });
}