class Kategori {
  final int? idKategori;
  final String namaKategori;
  final int? idPengguna;

  const Kategori({
    this.idKategori,
    required this.namaKategori,
    this.idPengguna,
  });

  Kategori copyWith({int? idKategori, String? namaKategori, int? idPengguna}) {
    return Kategori(
      idKategori: idKategori ?? this.idKategori,
      namaKategori: namaKategori ?? this.namaKategori,
      idPengguna: idPengguna ?? this.idPengguna,
    );
  }

  Map<String, dynamic> toMap(bool includeId) {
    return {
      if (includeId && idKategori != null) 'id_kategori': idKategori,
      'nama_kategori': namaKategori,
      if (idPengguna != null) 'id_pengguna': idPengguna,
    };
  }

  factory Kategori.fromMap(Map<String, dynamic> map) {
    return Kategori(
      idKategori: map['id_kategori'] as int?,
      namaKategori: map['nama_kategori']?.toString() ?? '',
      idPengguna: (map['id_pengguna'] as num?)?.toInt(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Kategori &&
        other.idKategori == idKategori &&
        other.namaKategori == namaKategori &&
        other.idPengguna == idPengguna;
  }

  @override
  int get hashCode => Object.hash(idKategori, namaKategori, idPengguna);
}
