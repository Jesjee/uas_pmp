import 'package:flutter/material.dart';
import '../models/penggajian.dart';
import '../services/data_service.dart';

class PenggajianScreen extends StatefulWidget {
  const PenggajianScreen({super.key});

  @override
  State<PenggajianScreen> createState() => _PenggajianScreenState();
}

class _PenggajianScreenState extends State<PenggajianScreen> {
  final DataService _dataService = DataService();

  // Transaksi GET ALL DATA
  List<Penggajian> get _daftarPenggajian => _dataService.getAllPenggajian();

  String _formatRupiah(double value) {
    final str = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      final posFromRight = str.length - i;
      buffer.write(str[i]);
      if (posFromRight > 1 && posFromRight % 3 == 1) buffer.write('.');
    }
    return 'Rp $buffer';
  }

  void _bukaFormDialog({Penggajian? penggajian}) {
    final formKey = GlobalKey<FormState>();
    final bulanController =
    TextEditingController(text: penggajian?.bulan.toString() ?? '');
    final tahunController =
    TextEditingController(text: penggajian?.tahun.toString() ?? '');
    final gajiPokokController =
    TextEditingController(text: penggajian?.gajiPokok.toString() ?? '');
    final tunjanganController = TextEditingController(
        text: penggajian?.tunjangan == null || penggajian?.tunjangan == 0
            ? ''
            : penggajian!.tunjangan.toString());
    int? selectedKaryawanId = penggajian?.karyawanId;
    final isEdit = penggajian != null;
    final daftarKaryawan = _dataService.getAllKaryawan();

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(isEdit ? 'Edit Penggajian' : 'Tambah Penggajian'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<int>(
                    initialValue: selectedKaryawanId,
                    decoration: const InputDecoration(labelText: 'Karyawan'),
                    items: daftarKaryawan
                        .map((k) => DropdownMenuItem(
                      value: k.id,
                      child: Text(k.nama),
                    ))
                        .toList(),
                    onChanged: (value) {
                      setDialogState(() => selectedKaryawanId = value);
                    },
                    validator: (v) => v == null ? 'Wajib dipilih' : null,
                  ),
                  TextFormField(
                    controller: bulanController,
                    decoration: const InputDecoration(labelText: 'Bulan (1-12)'),
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Wajib diisi';
                      final n = int.tryParse(v);
                      if (n == null || n < 1 || n > 12) return 'Bulan 1-12';
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: tahunController,
                    decoration: const InputDecoration(labelText: 'Tahun'),
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                    (v == null || v.isEmpty) ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: gajiPokokController,
                    decoration: const InputDecoration(labelText: 'Gaji Pokok'),
                    keyboardType: TextInputType.number,
                    validator: (v) =>
                    (v == null || v.isEmpty) ? 'Wajib diisi' : null,
                  ),
                  TextFormField(
                    controller: tunjanganController,
                    decoration: const InputDecoration(
                      labelText: 'Tunjangan (opsional)',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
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

                final tunjanganText = tunjanganController.text.trim();

                final data = Penggajian(
                  id: penggajian?.id ?? 0,
                  bulan: int.parse(bulanController.text),
                  tahun: int.parse(tahunController.text),
                  gajiPokok: double.parse(gajiPokokController.text),
                  tunjangan:
                  tunjanganText.isEmpty ? 0 : double.parse(tunjanganText),
                  karyawanId: selectedKaryawanId!,
                );

                if (isEdit) {
                  // Transaksi UPDATE
                  _dataService.updatePenggajian(penggajian.id, data);
                } else {
                  // Transaksi POST
                  _dataService.postPenggajian(data);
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
    final data = _daftarPenggajian;

    return Scaffold(
      appBar: AppBar(title: const Text('Data Penggajian')),
      body: data.isEmpty
          ? const Center(child: Text('Belum ada data penggajian'))
          : ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          final p = data[index];
          final namaKaryawan = _dataService.getNamaKaryawan(p.karyawanId);
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              title: Text(namaKaryawan),
              subtitle: Text(
                  'Periode ${p.bulan}/${p.tahun}\nTotal: ${_formatRupiah(p.totalGaji)}'),
              isThreeLine: true,
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () => _bukaFormDialog(penggajian: p),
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