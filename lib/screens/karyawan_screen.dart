import 'package:flutter/material.dart';
import '../models/karyawan.dart';
import '../services/data_service.dart';

class KaryawanScreen extends StatefulWidget {
  const KaryawanScreen({super.key});

  @override
  State<KaryawanScreen> createState() => _KaryawanScreenState();
}

class _KaryawanScreenState extends State<KaryawanScreen> {
  final DataService _dataService = DataService();

  // Transaksi GET ALL DATA
  List<Karyawan> get _daftarKaryawan => _dataService.getAllKaryawan();

  void _bukaFormDialog({Karyawan? karyawan}) {
    final formKey = GlobalKey<FormState>();
    final namaController = TextEditingController(text: karyawan?.nama ?? '');
    final jabatanController =
    TextEditingController(text: karyawan?.jabatan ?? '');
    int? selectedDepartemenId = karyawan?.departemenId;
    final isEdit = karyawan != null;
    final daftarDepartement = _dataService.getAllDepartement();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(isEdit ? 'Edit Karyawan' : 'Tambah Karyawan'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama'),
                  validator: (v) =>
                  (v == null || v.isEmpty) ? 'Wajib diisi' : null,
                ),
                TextFormField(
                  controller: jabatanController,
                  decoration: const InputDecoration(labelText: 'Jabatan'),
                  validator: (v) =>
                  (v == null || v.isEmpty) ? 'Wajib diisi' : null,
                ),
                DropdownButtonFormField<int>(
                  initialValue: selectedDepartemenId,
                  decoration: const InputDecoration(labelText: 'Departement'),
                  items: daftarDepartement
                      .map((d) => DropdownMenuItem(
                    value: d.id,
                    child: Text(d.namaDepartement),
                  ))
                      .toList(),
                  onChanged: (value) {
                    setDialogState(() => selectedDepartemenId = value);
                  },
                  validator: (v) => v == null ? 'Wajib dipilih' : null,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!formKey.currentState!.validate()) return;

                final data = Karyawan(
                  id: karyawan?.id ?? 0,
                  nama: namaController.text.trim(),
                  jabatan: jabatanController.text.trim(),
                  departemenId: selectedDepartemenId!,
                );

                if (isEdit) {
                  // Transaksi UPDATE
                  _dataService.updateKaryawan(karyawan.id, data);
                } else {
                  // Transaksi POST
                  _dataService.postKaryawan(data);
                }

                setState(() {});
                Navigator.pop(ctx);
              },
              child: Text(isEdit ? 'Update' : 'Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _daftarKaryawan;

    return Scaffold(
      appBar: AppBar(title: const Text('Data Karyawan')),
      body: data.isEmpty
          ? const Center(child: Text('Belum ada data karyawan'))
          : ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          final k = data[index];
          final namaDepartement =
          _dataService.getNamaDepartement(k.departemenId);
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(k.nama),
              subtitle: Text('${k.jabatan} - $namaDepartement'),
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () => _bukaFormDialog(karyawan: k),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _bukaFormDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}