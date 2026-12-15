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

  test('fetchBarangList dengan repository kosong: kosong true', () async {
    final repo = FakeBarangRepository();
    final vm = BarangViewModel(repo);

    await vm.fetchBarangList();

    expect(vm.kosong, isTrue); // true, karena list kosong, nggak lagi memuat, dan tidak gagal. Ketiga syarat &&-nya terpenuhi
    expect(vm.gagalMemuat, isFalse); // false, karena getAllBarang() di fake tidak melempar error (shouldThrow default-nya false)
    expect(vm.barangList, isEmpty); // isEmpty, karena fake-nya dibuat tanpa initialItems
  });
}