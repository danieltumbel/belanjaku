import '../../models/barang.dart';
import '../repositories/barang_repository.dart';

class FakeBarangRepository implements BarangRepository {
  final List<Barang> _items;
  final bool shouldThrow;
  int _nextId;

  FakeBarangRepository({
    List<Barang>? initialItems,
    this.shouldThrow = false,
    int startId = 1,
  }) : _items = List<Barang>.from(initialItems ?? const []),
       _nextId = startId;

  void _checkError() {
    if (shouldThrow) {
      throw StateError('Gagal mengakses data barang tiruan');
    }
  }

  @override
  Future<List<Barang>> getAllBarang({int? idDaftar}) async {
    _checkError();
    if (idDaftar == null) {
      return List<Barang>.unmodifiable(_items);
    }
    return List<Barang>.unmodifiable(
      _items.where((item) => item.idDaftar == idDaftar),
    );
  }

  @override
  Future<Barang> addBarang(Barang barang) async {
    _checkError();
    final created = barang.copyWith(idBarang: barang.idBarang ?? _nextId++);
    _items.add(created);
    return created;
  }

  Future<Barang> updateBarang(Barang barang) async {
    _checkError();
    final index = _items.indexWhere((item) => item.idBarang == barang.idBarang);
    if (index == -1) {
      throw StateError('Barang dengan id ${barang.idBarang} tidak ditemukan');
    }
    _items[index] = barang;
    return barang;
  }

  @override
  Future<void> deleteBarang(int idBarang) async {
    _checkError();
    _items.removeWhere((item) => item.idBarang == idBarang);
  }
}
