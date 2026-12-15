import 'package:flutter/foundation.dart';

import '/Peran_1/data/repositories/barang_repository.dart';
import '/Peran_1/models/barang.dart';

class BarangViewModel extends ChangeNotifier {
  final BarangRepository _barangRepository;

  BarangViewModel(this._barangRepository);

  List<Barang> _barangList = [];
  List<Barang> get barangList => _barangList;
  bool _sedangMemuat = false;
  bool get sedangMemuat => _sedangMemuat;
  bool _gagalMemuat = false;
  bool get gagalMemuat => _gagalMemuat;
  bool get kosong => _barangList.isEmpty && !_sedangMemuat && !_gagalMemuat;

  Future<void> fetchBarangList() async {
    _sedangMemuat = true;
    _gagalMemuat = false;
    notifyListeners();
    try {
      // ngambil data barang dari repository, terus nyimpen hasilnya ke viewmodel
      _barangList = await _barangRepository.getAllBarang();
    } catch (e) {
      _gagalMemuat = true;
      if (kDebugMode) {
        print('Error fetching barang list: $e');
      }
    } finally {
      _sedangMemuat = false;
      notifyListeners();
    }
  }

  Future<String?> hapusBarang(int idBarang) async {
    try {
      await _barangRepository.deleteBarang(idBarang);
      _barangList = _barangList.where((b) => b.idBarang != idBarang).toList();
      notifyListeners();
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Error hapus barang: $e');
      }
      return 'Gagal menghapus barang';
    }
  }
  
  Future<String?> tambahBarang(Barang barang) async {
    if (barang.namaBarang.trim().isEmpty) {
      return 'Nama barang tidak boleh kosong';
    }
    if (barang.jumlah <= 0) {
      return 'Jumlah barang harus lebih dari 0';
    }
    if (barang.satuan.trim().isEmpty) {
      return 'Satuan tidak boleh kosong';
    }

    try {
      final baru = await _barangRepository.addBarang(barang);
      _barangList = [..._barangList, baru];
      notifyListeners();
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Error tambah barang: $e');
      }
      return 'Gagal menambah barang';
    }
  }

  Future<String?> ubahStatusDibeli(Barang barang) async {
    try {
      final diperbarui = barang.copyWith(statusDibeli: !barang.statusDibeli);
      final hasil = await _barangRepository.updateBarang(diperbarui);
      _barangList = _barangList
          .map((b) => b.idBarang == hasil.idBarang ? hasil : b)
          .toList();
      notifyListeners();
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Error ubah status: $e');
      }
      return 'Gagal mengubah status barang';
    }
  }

  String? _validasiBarang(Barang barang) {
    if (barang.namaBarang.trim().isEmpty) {
      return 'Nama barang tidak boleh kosong';
    }
    if (barang.jumlah <= 0) {
      return 'Jumlah barang harus lebih dari 0';
    }
    if (barang.satuan.trim().isEmpty) {
      return 'Satuan tidak boleh kosong';
    }
    return null;
  }

  Future<String?> editBarang(Barang barang) async {
    final pesanValidasi = _validasiBarang(barang);
    if (pesanValidasi != null) {
      return pesanValidasi;
    }

    try {
      final hasil = await _barangRepository.updateBarang(barang);
      _barangList = _barangList
          .map((b) => b.idBarang == hasil.idBarang ? hasil : b)
          .toList();
      notifyListeners();
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Error edit barang: $e');
      }
      return 'Gagal mengubah barang';
    }
  }
}