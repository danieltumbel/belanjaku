import 'package:flutter/foundation.dart';

import '../data/repositories/barang_repository.dart';
import '../models/barang.dart';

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

  // void ubah(int idBarang) {
  //   _perbaruiBarang([
  //     for (final (i, barang) in _barangList.indexed)
  //       if (i == idBarang) barang.statusDibeli() else barang,
  //   ]);
  // }

  // void _perbaruiBarang(List<Barang> barang) {
  //   _barangList = List.unmodifiable(barang);
  //   notifyListeners();
  // }
}