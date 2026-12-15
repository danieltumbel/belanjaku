import '/Peran_1/models/barang.dart';

abstract class BarangRemoteDataSource {
  Future<List<Barang>> getAllBarang({int? idDaftar});

  Future<Barang> addBarang(Barang barang);

  Future<Barang> updateBarang(Barang barang);

  Future<void> deleteBarang(int idBarang);
}
