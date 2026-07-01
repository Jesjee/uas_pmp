class Karyawan {
  int id;
  String nama;
  String jabatan;
  int departemenId; // FK -> Departemen.id

  Karyawan({
    required this.id,
    required this.nama,
    required this.jabatan,
    required this.departemenId,
  });

  factory Karyawan.fromMap(Map<String, dynamic> map) {
    return Karyawan(
      id: map['id'],
      nama: map['nama'],
      jabatan: map['jabatan'],
      departemenId: map['departemen_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'jabatan': jabatan,
      'departemen_id': departemenId,
    };
  }
}