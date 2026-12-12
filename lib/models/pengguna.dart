class Pengguna {
  final int? idPengguna;
  final String nama;
  final String email;
  final String? password;
  final DateTime? createdAt;

  const Pengguna({
    this.idPengguna,
    required this.nama,
    required this.email,
    this.password,
    this.createdAt,
  });

  Pengguna copyWith({
    int? idPengguna,
    String? nama,
    String? email,
    String? password,
    DateTime? createdAt,
  }) {
    return Pengguna(
      idPengguna: idPengguna ?? this.idPengguna,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      password: password ?? this.password,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap({
    bool includeId = false,
    bool includePassword = false,
  }) {
    return {
      if (includeId && idPengguna != null) 'id_pengguna': idPengguna,
      'nama': nama,
      'email': email,
      if (includePassword && password != null) 'password': password,
      if (createdAt != null) 'created_at': createdAt!.toIso8601String(),
    };
  }

  factory Pengguna.fromMap(Map<String, dynamic> map) {
    final rawCreatedAt = map['created_at'];
    DateTime? parsedCreatedAt;
    if (rawCreatedAt is DateTime) {
      parsedCreatedAt = rawCreatedAt;
    } else if (rawCreatedAt is String && rawCreatedAt.isNotEmpty) {
      parsedCreatedAt = DateTime.tryParse(rawCreatedAt);
    }
    return Pengguna(
      idPengguna: (map['id_pengguna'] as num?)?.toInt(),
      nama: map['nama'] as String? ?? '',
      email: map['email'] as String? ?? '',
      password: map['password'] as String?,
      createdAt: parsedCreatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Pengguna &&
        other.idPengguna == idPengguna &&
        other.nama == nama &&
        other.email == email &&
        other.password == password &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(idPengguna, nama, email, password, createdAt);
}
