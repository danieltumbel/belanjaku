import 'package:supabase_flutter/supabase_flutter.dart';
import '../../models/barang.dart';
import 'barang_repository.dart';

class BarangRepositoryImpl implements BarangRepository {
  final SupabaseClient _client;
  final String _tableName;

  BarangRepositoryImpl({SupabaseClient? client, String tableName = 'barang'})
    : _client = client ?? Supabase.instance.client,
      _tableName = tableName;

  @override
  Future<List<Barang>> getAllBarang({int? idDaftar}) async {
    final query = _client.from(_tableName).select();
    final List<dynamic> rows = idDaftar != null
        ? await query
              .eq('id_daftar', idDaftar)
              .order('id_barang', ascending: true)
        : await query.order('id_barang', ascending: true);
    return rows.map((row) => Barang.fromMap(row)).toList();
  }

  @override
  Future<Barang> addBarang(Barang barang) async {
    final response = await _client
        .from(_tableName)
        .insert(barang.toMap(includeId: false))
        .select()
        .single();
    return Barang.fromMap(Map<String, dynamic>.from(response));
  }

  @override
  Future<Barang> updateBarang(Barang barang) async {
    final id = barang.idBarang;
    if (id == null) {
      throw ArgumentError(
        'idBarang tidak booleh kosong saat memperbarui data.',
      );
    }

    final response = await _client
        .from(_tableName)
        .update(barang.toMap(includeId: false))
          .eq('id_barang', id) 
        .select()
        .single();
    return Barang.fromMap(Map<String, dynamic>.from(response));
  }

  @override
  Future<void> deleteBarang(int idBarang) async {
    await _client.from(_tableName).delete().eq('id_barang', idBarang);
  }
}
