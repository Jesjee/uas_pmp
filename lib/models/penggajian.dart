class Penggajian {
  int id;
  int bulan;
  int tahun;
  double gajiPokok;
  double tunjangan;
  int karyawanId; // FK -> Karyawan.id

  Penggajian({
    required this.id,
    required this.bulan,
    required this.tahun,
    required this.gajiPokok,
    required this.tunjangan,
    required this.karyawanId,
  });

  // total gaji dihitung otomatis (mirip logic backend Django kamu)
  double get totalGaji => gajiPokok + tunjangan;

  factory Penggajian.fromMap(Map<String, dynamic> map) {
    return Penggajian(
      id: map['id'],
      bulan: map['bulan'],
      tahun: map['tahun'],
      gajiPokok: (map['gaji_pokok'] as num).toDouble(),
      tunjangan: (map['tunjangan'] as num).toDouble(),
      karyawanId: map['karyawan_id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'bulan': bulan,
      'tahun': tahun,
      'gaji_pokok': gajiPokok,
      'tunjangan': tunjangan,
      'total_gaji': totalGaji,
      'karyawan_id': karyawanId,
    };
  }
}