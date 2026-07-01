import '../models/departement.dart';
import '../models/karyawan.dart';
import '../models/penggajian.dart';

/// Class ini berperan sebagai "database dummy" di memori.
/// Data awal disusun berbasis List<Map<String, dynamic>> (simulasi JSON dari API),
/// lalu dikonversi jadi List<ClassModel> lewat factory fromMap() di tiap model.
class DataService {
  // Singleton - 1 instance dipakai bersama di seluruh aplikasi
  static final DataService _instance = DataService._internal();
  factory DataService() => _instance;
  DataService._internal();

  // ------------------------------------------------------------
  // DATA DUMMY MENTAH (List berisi Map) - sumber data awal
  // ------------------------------------------------------------
  static final List<Map<String, dynamic>> _dummyDepartementMap = [
    {'id': 1, 'nama_departemen': 'Teknologi Informasi', 'lokasi': 'Gedung A Lt.3'},
    {'id': 2, 'nama_departemen': 'Keuangan', 'lokasi': 'Gedung A Lt.1'},
    {'id': 3, 'nama_departemen': 'Sumber Daya Manusia', 'lokasi': 'Gedung B Lt.2'},
    {'id': 4, 'nama_departemen': 'Marketing', 'lokasi': 'Gedung B Lt.1'},
    {'id': 5, 'nama_departemen': 'Operasional', 'lokasi': 'Gedung C Lt.1'},
  ];

  static final List<Map<String, dynamic>> _dummyKaryawanMap = [
    {'id': 1, 'nama': 'Jesica Anatasya Simatupang', 'jabatan': 'Senior Staff IT', 'departemen_id': 1},
    {'id': 2, 'nama': 'Budi Santoso', 'jabatan': 'Staff Keuangan', 'departemen_id': 2},
    {'id': 3, 'nama': 'Sari Dewi', 'jabatan': 'HRD', 'departemen_id': 3},
    {'id': 4, 'nama': 'Rina Wulandari', 'jabatan': 'Marketing Executive', 'departemen_id': 4},
    {'id': 5, 'nama': 'Asep Badboyz', 'jabatan': 'IT Support', 'departemen_id': 1},
    {'id': 6, 'nama': 'Dedi Kurniawan', 'jabatan': 'Staff Operasional', 'departemen_id': 5},
    {'id': 7, 'nama': 'Putri Handayani', 'jabatan': 'Staff HRD', 'departemen_id': 3},
    {'id': 8, 'nama': 'Agus Setiawan', 'jabatan': 'Backend Developer', 'departemen_id': 1},
    {'id': 9, 'nama': 'Nina Marlina', 'jabatan': 'Staff Keuangan', 'departemen_id': 2},
    {'id': 10, 'nama': 'Rizky Ramadhan', 'jabatan': 'Marketing Staff', 'departemen_id': 4},
    {'id': 11, 'nama': 'Lestari Wijaya', 'jabatan': 'UI/UX Designer', 'departemen_id': 1},
    {'id': 12, 'nama': 'Fajar Nugroho', 'jabatan': 'Staff Operasional', 'departemen_id': 5},
    {'id': 13, 'nama': 'Yulia Anggraini', 'jabatan': 'HRD Manager', 'departemen_id': 3},
    {'id': 14, 'nama': 'Hendra Gunawan', 'jabatan': 'Finance Manager', 'departemen_id': 2},
    {'id': 15, 'nama': 'Melati Putri', 'jabatan': 'Marketing Manager', 'departemen_id': 4},
  ];

  static final List<Map<String, dynamic>> _dummyPenggajianMap = [
    {'id': 1, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 6000000.0, 'tunjangan': 1000000.0, 'karyawan_id': 1},
    {'id': 2, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 4000000.0, 'tunjangan': 250000.0, 'karyawan_id': 2},
    {'id': 3, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 4200000.0, 'tunjangan': 300000.0, 'karyawan_id': 3},
    {'id': 4, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 4500000.0, 'tunjangan': 500000.0, 'karyawan_id': 4},
    {'id': 5, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 5600000.0, 'tunjangan': 1200000.0, 'karyawan_id': 5},
    {'id': 6, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 3800000.0, 'tunjangan': 200000.0, 'karyawan_id': 6},
    {'id': 7, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 3900000.0, 'tunjangan': 250000.0, 'karyawan_id': 7},
    {'id': 8, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 6200000.0, 'tunjangan': 800000.0, 'karyawan_id': 8},
    {'id': 9, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 4100000.0, 'tunjangan': 300000.0, 'karyawan_id': 9},
    {'id': 10, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 4300000.0, 'tunjangan': 400000.0, 'karyawan_id': 10},
    {'id': 11, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 5900000.0, 'tunjangan': 700000.0, 'karyawan_id': 11},
    {'id': 12, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 3700000.0, 'tunjangan': 200000.0, 'karyawan_id': 12},
    {'id': 13, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 7000000.0, 'tunjangan': 1500000.0, 'karyawan_id': 13},
    {'id': 14, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 7500000.0, 'tunjangan': 1800000.0, 'karyawan_id': 14},
    {'id': 15, 'bulan': 6, 'tahun': 2026, 'gaji_pokok': 6800000.0, 'tunjangan': 1300000.0, 'karyawan_id': 15},
  ];

  // ------------------------------------------------------------
  // "DATABASE" runtime - hasil konversi Map -> List<ClassModel>
  // ------------------------------------------------------------
  final List<Departement> _departementList =
  _dummyDepartementMap.map((m) => Departement.fromMap(m)).toList();

  final List<Karyawan> _karyawanList =
  _dummyKaryawanMap.map((m) => Karyawan.fromMap(m)).toList();

  final List<Penggajian> _penggajianList =
  _dummyPenggajianMap.map((m) => Penggajian.fromMap(m)).toList();

  // ==============================================================
  // DEPARTEMENT - GET ALL, POST, UPDATE
  // ==============================================================
  List<Departement> getAllDepartement() => List.unmodifiable(_departementList);

  void postDepartement(Departement departement) {
    final idBaru = _departementList.isEmpty
        ? 1
        : _departementList.map((d) => d.id).reduce((a, b) => a > b ? a : b) + 1;
    departement.id = idBaru;
    _departementList.add(departement);
  }

  void updateDepartement(int id, Departement dataBaru) {
    final index = _departementList.indexWhere((d) => d.id == id);
    if (index != -1) {
      dataBaru.id = id;
      _departementList[index] = dataBaru;
    }
  }

  // ==============================================================
  // KARYAWAN - GET ALL, POST, UPDATE
  // ==============================================================
  List<Karyawan> getAllKaryawan() => List.unmodifiable(_karyawanList);

  void postKaryawan(Karyawan karyawan) {
    final idBaru = _karyawanList.isEmpty
        ? 1
        : _karyawanList.map((k) => k.id).reduce((a, b) => a > b ? a : b) + 1;
    karyawan.id = idBaru;
    _karyawanList.add(karyawan);
  }

  void updateKaryawan(int id, Karyawan dataBaru) {
    final index = _karyawanList.indexWhere((k) => k.id == id);
    if (index != -1) {
      dataBaru.id = id;
      _karyawanList[index] = dataBaru;
    }
  }

  // Helper relasi: ambil nama departement dari id
  String getNamaDepartement(int departementId) {
    final dep = _departementList.where((d) => d.id == departementId);
    return dep.isNotEmpty ? dep.first.namaDepartement : '-';
  }

  // ==============================================================
  // PENGGAJIAN - GET ALL, POST, UPDATE
  // ==============================================================
  List<Penggajian> getAllPenggajian() => List.unmodifiable(_penggajianList);

  void postPenggajian(Penggajian penggajian) {
    final idBaru = _penggajianList.isEmpty
        ? 1
        : _penggajianList.map((p) => p.id).reduce((a, b) => a > b ? a : b) + 1;
    penggajian.id = idBaru;
    _penggajianList.add(penggajian);
  }

  void updatePenggajian(int id, Penggajian dataBaru) {
    final index = _penggajianList.indexWhere((p) => p.id == id);
    if (index != -1) {
      dataBaru.id = id;
      _penggajianList[index] = dataBaru;
    }
  }

  // Helper relasi: ambil nama karyawan dari id
  String getNamaKaryawan(int karyawanId) {
    final k = _karyawanList.where((k) => k.id == karyawanId);
    return k.isNotEmpty ? k.first.nama : '-';
  }
}