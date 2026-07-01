import 'package:flutter/material.dart';
import '../models/departement.dart';
import '../services/data_service.dart';

class DepartementScreen extends StatefulWidget {
  const DepartementScreen({super.key});

  @override
  State<DepartementScreen> createState() => _DepartementScreenState();
}

class _DepartementScreenState extends State<DepartementScreen> {
  final DataService _dataService = DataService();

  // Transaksi GET ALL DATA
  List<Departement> get _daftarDepartement => _dataService.getAllDepartement();

  void _bukaFormDialog({Departement? departement}) {
    final formKey = GlobalKey<FormState>();
    final namaController =
    TextEditingController(text: departement?.namaDepartement ?? '');
    final lokasiController =
    TextEditingController(text: departement?.lokasi ?? '');
    final isEdit = departement != null;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(isEdit ? 'Edit Departement' : 'Tambah Departement'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(labelText: 'Nama Departement'),
                validator: (v) =>
                (v == null || v.isEmpty) ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: lokasiController,
                decoration: const InputDecoration(labelText: 'Lokasi'),
                validator: (v) =>
                (v == null || v.isEmpty) ? 'Wajib diisi' : null,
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

              final data = Departement(
                id: departement?.id ?? 0,
                namaDepartement: namaController.text.trim(),
                lokasi: lokasiController.text.trim(),
              );

              if (isEdit) {
                // Transaksi UPDATE
                _dataService.updateDepartement(departement.id, data);
              } else {
                // Transaksi POST
                _dataService.postDepartement(data);
              }

              setState(() {});
              Navigator.pop(ctx);
            },
            child: Text(isEdit ? 'Update' : 'Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _daftarDepartement;

    return Scaffold(
      appBar: AppBar(title: const Text('Data Departement')),
      body: data.isEmpty
          ? const Center(child: Text('Belum ada data departement'))
          : ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          final d = data[index];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.apartment),
              title: Text(d.namaDepartement),
              subtitle: Text(d.lokasi),
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () => _bukaFormDialog(departement: d),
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