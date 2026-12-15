import 'package:flutter_test/flutter_test.dart';
import 'package:belanjaku/Peran_1/data/repositories/fake_barang_repository.dart';
import 'package:belanjaku/Peran_1/models/barang.dart';
import 'package:belanjaku/Peran_2/viewmodels/barang_viewmodel.dart';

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

  test('tambahBarang dengan nama kosong ditolak dan list tidak bertambah', () async {
    final repo = FakeBarangRepository();
    final vm = BarangViewModel(repo);

    final hasil = await vm.tambahBarang(
      const Barang(namaBarang: '', jumlah: 1, satuan: 'kg'),
    );

    expect(hasil, 'Nama barang tidak boleh kosong');
    expect(vm.barangList, isEmpty);
  });

  test('tambahBarang berhasil menambahkan barang ke list', () async {
    final repo = FakeBarangRepository();
    final vm = BarangViewModel(repo);

    final hasil = await vm.tambahBarang(
      const Barang(namaBarang: 'Beras bulog', jumlah: 5, satuan: 'kg'),
    );

    expect(hasil, isNull);
    expect(vm.barangList.length, 1);
    expect(vm.barangList.first.namaBarang, 'Beras bulog');
    expect(vm.barangList.first.idBarang, isNotNull);
  });

  test('hapusBarang berhasil menghapus barang dari list', () async {
    final repo = FakeBarangRepository(
      initialItems: const [
        Barang(idBarang: 1, namaBarang: 'Beras bulog', jumlah: 2, satuan: 'kg'),
      ],
    );
    final vm = BarangViewModel(repo);

    await vm.fetchBarangList();
    expect(vm.barangList.length, 1);

    final hasil = await vm.hapusBarang(1);
    expect(hasil, isNull);
    expect(vm.barangList, isEmpty);
    expect(await repo.getAllBarang(), isEmpty);
  });

  test('ubahStatusDibeli membalik statusDibeli barang', () async {
    final repo = FakeBarangRepository(
      initialItems: const [
        Barang(
          idBarang: 1,
          namaBarang: 'Beras bulog',
          jumlah: 2,
          satuan: 'kg',
          statusDibeli: false,
        ),
      ],
    );
    final vm = BarangViewModel(repo);

    await vm.fetchBarangList();
    expect(vm.barangList.first.statusDibeli, isFalse);

    final hasil = await vm.ubahStatusDibeli(vm.barangList.first);

    expect(hasil, isNull);
    expect(vm.barangList.first.statusDibeli, isTrue);
  });

test('editBarang gagal jika jumlah kurang atau sama dengan 0', () async {
    final repo = FakeBarangRepository(
      initialItems: const [
        Barang(idBarang: 1, namaBarang: 'Beras bulog', jumlah: 2, satuan: 'kg'),
      ],
    );
    final vm = BarangViewModel(repo);
    await vm.fetchBarangList();

    final hasil = await vm.editBarang(
      const Barang(idBarang: 1, namaBarang: 'Beras bulog', jumlah: 0, satuan: 'kg'),
    );

    expect(hasil, 'Jumlah barang harus lebih dari 0');
    expect(vm.barangList.first.jumlah, 2);
  });

  test('editBarang memperbarui data barang pada list dan repository', () async {
    final repo = FakeBarangRepository(
      initialItems: const [
        Barang(idBarang: 1, namaBarang: 'Beras bulog', jumlah: 2, satuan: 'kg'),
      ],
    );
    final vm = BarangViewModel(repo);
    await vm.fetchBarangList();

    final hasil = await vm.editBarang(
      const Barang(idBarang: 1, namaBarang: 'Beras premium', jumlah: 5, satuan: 'kg'),
    );

    expect(hasil, isNull);
    expect(vm.barangList.first.namaBarang, 'Beras premium');
    expect(vm.barangList.first.jumlah, 5);
  });
}