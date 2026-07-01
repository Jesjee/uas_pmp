class Departement {
  int id;
  String namaDepartement;
  String lokasi;

  Departement({
    required this.id,
    required this.namaDepartement,
    required this.lokasi,
  });

  factory Departement.fromMap(Map<String, dynamic> map) {
    return Departement(
      id: map['id'],
      namaDepartement: map['nama_departemen'],
      lokasi: map['lokasi'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama_departemen': namaDepartement,
      'lokasi': lokasi,
    };
  }
}