import 'package:flutter_test/flutter_test.dart';
import 'package:belanjaku/Peran_1/data/repositories/fake_barang_repository.dart';
import 'package:belanjaku/Peran_1/models/barang.dart';

void main() {
  group('Barnag model mapping', () {
    test(
      'fromMap dan toMap memetakan seluru kolomm tablel barang dengan benar',
      () {
        final row = <String, dynamic>{
          'id_barang': 1,
          'nama_barang': 'Beras Bulog',
          'jumlah': 5,
          'satuan': 'kg',
          'status_beli': false,
          'id_daftar': 10,
          'id_kategori': 2,
        };

        final barang = Barang.fromMap(row);
        expect(barang.idBarang, 1);
        expect(barang.namaBarang, 'Beras Bulog');
        expect(barang.jumlah, 5);
        expect(barang.statusDibeli, isFalse);
        expect(barang.idDaftar, 10);
        expect(barang.idKategori, 2);

        final withoutId = barang.toMap(includeId: false);
        expect(withoutId.containsKey('id_barang'), isFalse);
        expect(withoutId['nama_barang'], 'Beras Bulog');
        expect(withoutId['status_dibeli'], isFalse);

        final withId = barang.toMap(includeId: true);
        expect(withId['id_barang'], 1);
      },
    );
  });

  group('FakeBarangRepository', () {
    late FakeBarangRepository repository;

    setUp(() {
      repository = FakeBarangRepository(
        initialItems: const [
          Barang(
            idBarang: 1,
            namaBarang: 'Minyak Goreng Bimoly',
            jumlah: 2,
            satuan: 'liter',
            statusDibeli: false,
            idDaftar: 1,
            idKategori: 1,
          ),
          Barang(
            idBarang: 2,
            namaBarang: 'Sabun Dettol',
            jumlah: 2,
            satuan: 'pcs',
            statusDibeli: true,
            idDaftar: 2,
            idKategori: 3,
          ),
        ],
        startId: 3,
      );
    });

    test(
      'getAllBarang mengembalikan semua data atau menyaring berdasarkan idDaftar',
      () async {
        final all = await repository.getAllBarang();
        final filtered = await repository.getAllBarang(idDaftar: 1);

        expect(all.length, 2);
        expect(filtered.length, 1);
        expect(filtered.first.namaBarang, 'Minyak Goreng Bimoly');
      },
    );

    test(
      'AddBarang menambahka item baru dan mengisi id otomatis jika null',
      () async {
        final created = await repository.addBarang(
          const Barang(
            namaBarang: 'Tepung Terigu',
            jumlah: 1,
            satuan: 'kg',
            statusDibeli: false,
            idDaftar: 1,
            idKategori: 2,
          ),
        );

        expect(created.idBarang, 3);
        expect(created.namaBarang, 'Tepung Terigu');

        final all = await repository.getAllBarang(idDaftar: 1);
        expect(all.length, 2);
      },
    );

    test('updateBarang memperbarui data item yang sudah ada', () async {
      final updated = await repository.updateBarang(
        const Barang(
          idBarang: 1,
          namaBarang: 'Minyak Goreng Bimoly',
          jumlah: 2,
          satuan: 'liter',
          statusDibeli: true,
          idDaftar: 1,
          idKategori: 1,
        ),
      );

      expect(updated.statusDibeli, isTrue);

      final items = await repository.getAllBarang(idDaftar: 1);
      expect(items.first.statusDibeli, isTrue);
    });

    test('deleteBarang menghapus item sesuai idBarang', () async {
      await repository.deleteBarang(1);

      final remaining = await repository.getAllBarang();
      expect(remaining.length, 1);
      expect(remaining.first.idBarang, 2);
    });

    test('memberikan error ketika shouldThrow bernilai true', () async {
      final errorRepo = FakeBarangRepository(shouldThrow: true);

      await expectLater(errorRepo.getAllBarang(), throwsA(isA<StateError>()));
    });
  });
}
