class DaftarBelanja {
  final int? idDaftar;
  final String namaDaftar;
  final DateTime? tanggal;
  final int? idPengguna;

  const DaftarBelanja({
    this.idDaftar,
    required this.namaDaftar,
    this.tanggal,
    this.idPengguna,
  });

  DaftarBelanja copyWith({
    int? idDaftar,
    String? namaDaftar,
    DateTime? tanggal,
    int? idPengguna,
  }) {
    return DaftarBelanja(
      idDaftar: idDaftar ?? this.idDaftar,
      namaDaftar: namaDaftar ?? this.namaDaftar,
      tanggal: tanggal ?? this.tanggal,
      idPengguna: idPengguna ?? this.idPengguna,
    );
  }

  Map<String, dynamic> toMap({bool includeId = false}) {
    return {
      if (includeId && idDaftar != null) 'id_daftar': idDaftar,
      'nama_daftar': namaDaftar,
      if (tanggal != null)
        'tanggal': tanggal!.toIso8601String().split('T').first,
      if (idPengguna != null) 'id_pengguna': idPengguna,
    };
  }

  factory DaftarBelanja.fromMap(Map<String, dynamic> map) {
    final rawTanggal = map['tanggal'];
    DateTime? parsedTanggal;
    if (rawTanggal is DateTime) {
      parsedTanggal = rawTanggal;
    } else if (rawTanggal is String && rawTanggal.isNotEmpty) {
      parsedTanggal = DateTime.tryParse(rawTanggal);
    }
    return DaftarBelanja(
      idDaftar: map['id_daftar'] as int?,
      namaDaftar: map['nama_daftar'] as String,
      tanggal: parsedTanggal,
      idPengguna: map['id_pengguna'] as int?,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DaftarBelanja &&
        other.idDaftar == idDaftar &&
        other.namaDaftar == namaDaftar &&
        other.tanggal == tanggal &&
        other.idPengguna == idPengguna;
  }

  @override
  int get hashCode => Object.hash(idDaftar, namaDaftar, tanggal, idPengguna);
}
