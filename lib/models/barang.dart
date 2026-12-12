class Barang {
  final int? idBarang;
  final String namaBarang;
  final int jumlah;
  final String satuan;
  final bool statusDibeli;
  final int? idDaftar;
  final int? idKategori;
  final String? namaKategori;

  const Barang({
    this.idBarang,
    required this.namaBarang,
    required this.jumlah,
    required this.satuan,
    this.statusDibeli = false,
    this.idDaftar,
    this.idKategori,
    this.namaKategori,
  });

  Barang copyWith({
    int? idBarang,
    String? namaBarang,
    int? jumlah,
    String? satuan,
    bool? statusDibeli,
    int? idDaftar,
    int? idKategori,
    String? namaKategori,
  }) {
    return Barang(
      idBarang: idBarang ?? this.idBarang,
      namaBarang: namaBarang ?? this.namaBarang,
      jumlah: jumlah ?? this.jumlah,
      satuan: satuan ?? this.satuan,
      statusDibeli: statusDibeli ?? this.statusDibeli,
      idDaftar: idDaftar ?? this.idDaftar,
      idKategori: idKategori ?? this.idKategori,
      namaKategori: namaKategori ?? this.namaKategori,
    );
  }

  
  Map<String, dynamic> toSupabaseMap({bool includeId = true}) {
    return {
      if (includeId && idBarang != null) 'id_barang': idBarang,
      'nama_barang': namaBarang,
      'jumlah': jumlah,
      'satuan': satuan,
      'status_dibeli': statusDibeli,
      if (idDaftar != null) 'id_daftar': idDaftar,
      if (idKategori != null) 'id_kategori': idKategori,
    };
  }


  factory Barang.fromSupabaseMap(Map<String, dynamic> map) {
    final kategoriRelasi = map['kategori'];
    String? namaKategoriDariJoin;
    if (kategoriRelasi is Map) {
      namaKategoriDariJoin = kategoriRelasi['nama_kategori']?.toString();
    }

    return Barang(
      idBarang: (map['id_barang'] as num?)?.toInt(),
      namaBarang: map['nama_barang']?.toString() ?? '',
      jumlah: (map['jumlah'] as num?)?.toInt() ?? 1,
      satuan: map['satuan']?.toString() ?? 'unit',
      statusDibeli: map['status_dibeli'] == true,
      idDaftar: (map['id_daftar'] as num?)?.toInt(),
      idKategori: (map['id_kategori'] as num?)?.toInt(),
      namaKategori: map['nama_kategori']?.toString() ?? namaKategoriDariJoin,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Barang &&
        other.idBarang == idBarang &&
        other.namaBarang == namaBarang &&
        other.jumlah == jumlah &&
        other.satuan == satuan &&
        other.statusDibeli == statusDibeli &&
        other.idDaftar == idDaftar &&
        other.idKategori == idKategori &&
        other.namaKategori == namaKategori;
  }

  @override
  int get hashCode => Object.hash(
        idBarang,
        namaBarang,
        jumlah,
        satuan,
        statusDibeli,
        idDaftar,
        idKategori,
        namaKategori,
      );
}